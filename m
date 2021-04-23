From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mautrix-signal: init at 0.1.1
Date: Fri, 23 Apr 2021 02:13:17 +0000
Message-ID: <119285.c825336284@nixpkgs.nixlore.dev>
In-Reply-To: <119285@nixpkgs.nixlore.dev>
References: <119285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119285#issuecomment-825336284
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build requires the .git directory sadly

On Fri, 23 Apr 2021, 03:37 Sandro, ***@***.***> wrote:

> *@SuperSandro2000* commented on this pull request.
> ------------------------------
>
> In pkgs/applications/networking/instant-messengers/signald/default.nix
> <https://github.com/NixOS/nixpkgs/pull/119285#discussion_r618686396>:
>
> > @@ -0,0 +1,87 @@
> +{ lib, stdenv, fetchurl, fetchgit, jre, coreutils, gradle_6, git, perl
> +, makeWrapper }:
> +
> +let
> +  pname = "signald";
> +
> +  version = "0.13.1";
> +
> +  # This package uses the .git directory
> +  src = fetchgit {
>
> Cna this use fetchFromGitLab?
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/119285#pullrequestreview-642598412>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAGRJXDI4XWBVF3V3F33T5LTKB3IDANCNFSM422PWIYQ>
> .
>
