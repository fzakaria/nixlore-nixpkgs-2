From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helm-ls: init at 0.0.3
Date: Fri, 21 Apr 2023 04:29:52 +0000
Message-ID: <227150.rc1173292070@nixpkgs.nixlore.dev>
In-Reply-To: <227150@nixpkgs.nixlore.dev>
References: <227150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227150#discussion_r1173292070
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/helm-ls/default.nix b/pkgs/development/tools/misc/helm-ls/default.nix
> @@ -0,0 +1,50 @@
> +{ lib
> +, buildGoModule
> +, fetchFromGitHub
> +, installShellFiles
> +, testers
> +, helm-ls
> +}:
> +buildGoModule rec {

```suggestion
}:

buildGoModule rec {
```
