From: "addict3d" <addict3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.diagrams: init at 0.17.0
Date: Tue, 27 Oct 2020 17:36:58 +0000
Message-ID: <101533.c717408212@nixpkgs.nixlore.dev>
In-Reply-To: <101533@nixpkgs.nixlore.dev>
References: <101533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101533#issuecomment-717408212
X-GitHub-Login: addict3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me personally, I'd make use of this through a python environment,
rather than using it from top-level.

Happy to change the PR to match best practices.

On Tue, Oct 27, 2020, 1:16 PM Evan Stoll <notifications@github.com> wrote:

> *@evanjs* commented on this pull request.
> ------------------------------
>
> In pkgs/top-level/all-packages.nix
> <https://github.com/NixOS/nixpkgs/pull/101533#discussion_r512877362>:
>
> > @@ -3145,6 +3145,8 @@ in
>
>    dev86 = callPackage ../development/compilers/dev86 { };
>
> +  diagrams = with python3.pkgs; toPythonApplication diagrams;
>
> In the case of OpenRazer, I think it was appropriate due to the nature of
> the package, but I am also curious about best practices, especially in this
> case.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/101533#discussion_r512877362>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAAMASZF6U77QIWDNTOH2BTSM355TANCNFSM4S5MGCDQ>
> .
>
