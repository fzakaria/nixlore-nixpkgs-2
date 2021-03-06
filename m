From: "ralph-amissah" <ralph-amissah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Dlang update
Date: Sat, 06 Mar 2021 17:40:44 +0000
Message-ID: <115265.rc588909139@nixpkgs.nixlore.dev>
In-Reply-To: <115265.rc588902348@nixpkgs.nixlore.dev>
References: <115265@nixpkgs.nixlore.dev> <115265.rc588902348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115265#discussion_r588909139
X-GitHub-Login: ralph-amissah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/cheesecutter/default.nix b/pkgs/applications/audio/cheesecutter/default.nix
> @@ -8,13 +8,13 @@
> [...]
> +  version = "unstable-2021-02-27";
>  
>    src = fetchFromGitHub {
>      owner = "theyamo";
>      repo = "CheeseCutter";
> -    rev = "68d6518f0e6249a2a5d122fc80201578337c1277";
> -    sha256 = "0xspzjhc6cp3m0yd0mwxncg8n1wklizamxvidrnn21jgj3mnaq2q";
> +    rev = "84450d3614b8fb2cabda87033baab7bedd5a5c98";

Hey, thank you guys, so glad to see this getting done :-)

I am pretty new to Nix* but would find it extremely difficult to part with Nix* (for my best config & environment experience) or D (for the little programming/dev that I do).

If it happens again I will try to report breakage sooner ... and may catch such things fairly early.
(I try do my personal development on nixpkgs unstable and want the latest of everything to catch breakage early, while developing I would like it to build/work on latest. Pinning / flakes etc. would only become relevant (as security) with a tag or release)

Thank you for your efforts.  @lionello thank you for off list help with dub2nix and do you think that perhaps for discoverability that could somehow get into nix packages? Sorry for being a bit off-topic, but this seems a great opportunity to ask :-) _[is there anything i need to do, like close something on github? i am assuming there isn't, i am new to that too and reluctantly but in an odd way gratefully drawn in to interact with it]_
