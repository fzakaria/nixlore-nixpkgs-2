From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-fzf-history-search: init at unstable-23-03-08
Date: Mon, 10 Jul 2023 08:09:03 +0000
Message-ID: <242122.rc1257880973@nixpkgs.nixlore.dev>
In-Reply-To: <242122.patch.b05435b738f2@nixpkgs.nixlore.dev>
References: <242122@nixpkgs.nixlore.dev> <242122.patch.b05435b738f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242122#discussion_r1257880973
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zsh-fzf-history-search/default.nix b/pkgs/shells/zsh/zsh-fzf-history-search/default.nix
> @@ -0,0 +1,30 @@
> +{ lib, stdenv, fetchFromGitHub, substituteAll, pkgs, bash, fzf }:

```suggestion
{ lib
, stdenv
, fetchFromGitHub
, bash
, fzf
}:
```
One item per line is preferable for future diff.
