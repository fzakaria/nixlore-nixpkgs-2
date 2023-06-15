From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minimal-bootstrap: point bootstrap sources to tarballs.nixos.org
Date: Thu, 15 Jun 2023 03:57:31 +0000
Message-ID: <232576.rc1230394180@nixpkgs.nixlore.dev>
In-Reply-To: <232576.patch.cede8c0f3bb6@nixpkgs.nixlore.dev>
References: <232576@nixpkgs.nixlore.dev> <232576.patch.cede8c0f3bb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232576#discussion_r1230394180
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/bootstrap-sources.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/bootstrap-sources.nix
> @@ -25,10 +24,25 @@ rec {
> [...]
> +  #   /nix/store/<placeholder>.drv
> +  #
> +  # and then built:
> +  #
> +  #   /nix/store/<placeholder>
> +  #
>    src = import <nix/fetchurl.nix> {
>      inherit name;

```suggestion
```
