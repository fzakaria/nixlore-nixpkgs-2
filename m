From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] haskellPackages.hindent: unbreak by fetching more recent source
Date: Tue, 20 Oct 2020 05:21:29 +0000
Message-ID: <101082.c712597176@nixpkgs.nixlore.dev>
In-Reply-To: <101082@nixpkgs.nixlore.dev>
References: <101082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101082#issuecomment-712597176
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes makes sense, that's a better way. I will change this later today.

On Tue, Oct 20, 2020, 03:01 Dennis Gosnell <notifications@github.com> wrote:

> *@cdepillabout* commented on this pull request.
> ------------------------------
>
> In pkgs/development/haskell-modules/configuration-common.nix
> <https://github.com/NixOS/nixpkgs/pull/101082#discussion_r508147133>:
>
> > +    src = pkgs.fetchFromGitHub {
> +      owner = "mihaimaruseac";
> +      repo = "hindent";
> +      rev = "085417feebf6f24ec211a05eee6f28c3d7cc1caf";
> +      sha256 = "0336k34549ni3faz43fp5bpbgx85v6v4fjcincylwggwylfnnill";
> +    };
>
> Oh, also, is https://github.com/mihaimaruseac/hindent the new home of
> hindent? The latest hackage package (
> https://hackage.haskell.org/package/hindent-5.3.1) lists
> https://github.com/commercialhaskell/hindent as the home...
>
> which redirects to https://github.com/mihaimaruseac/hindent when you
> click on it... Okay, ignore this question then!
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/101082#discussion_r508147133>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAEQNT7I6PKZ2IV5AOTK6ITSLTOPHANCNFSM4SWPCFDA>
> .
>
