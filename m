From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flood: init at 3.1.0
Date: Sun, 22 Nov 2020 12:23:55 +0000
Message-ID: <102552.c731739875@nixpkgs.nixlore.dev>
In-Reply-To: <102552@nixpkgs.nixlore.dev>
References: <102552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102552#issuecomment-731739875
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I will try and see if it works.

On Sun, Nov 22, 2020, 09:19 Florian Beeres <notifications@github.com> wrote:

> *@cideM* commented on this pull request.
> ------------------------------
>
> In pkgs/applications/networking/flood/default.nix
> <https://github.com/NixOS/nixpkgs/pull/102552#discussion_r528327288>:
>
> > @@ -0,0 +1,17 @@
> +{ pkgs, nodejs, nodePackages, stdenv, lib, ... }:
> +
> +let
> +  nodePackagesLocal = import ./node-composition.nix {
>
> like many things in node ecosystem this package dependencies are always
> changing
>
> But if you were to just add flood to the shared node packages, generate.sh
> should just add whatever dependencies are required by flood specifically,
> while using shared dependencies if available, no?
>
> I'm not actually very familiar with the Node part of Nixpkgs either, I
> just did this one PR where I merged a lot of Node PRs with merge conflicts.
> But here I see no reason why flood can't be handled like all other Node
> tools.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/102552#discussion_r528327288>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAGOEN5QG7GLW3LQPA2TT5TSRD6VRANCNFSM4TICMXZA>
> .
>
