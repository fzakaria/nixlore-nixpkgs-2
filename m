From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lfs: init at 1.0.0
Date: Sun, 10 Oct 2021 16:31:14 +0000
Message-ID: <141178.rc725664440@nixpkgs.nixlore.dev>
In-Reply-To: <141178.patch.e094fbf2960b@nixpkgs.nixlore.dev>
References: <141178@nixpkgs.nixlore.dev> <141178.patch.e094fbf2960b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141178#discussion_r725664440
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/lfs/default.nix b/pkgs/tools/filesystems/lfs/default.nix
> @@ -0,0 +1,25 @@
> +{ lib
> +, fetchFromGitHub
> +, rustPlatform

> [Arguments should be listed in the order they are used, with the exception of `lib`, which always goes first.](https://nixos.org/manual/nixpkgs/unstable/#sec-syntax)

```suggestion
, rustPlatform
, fetchFromGitHub
```
