From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] goflow2: init at 1.3.3
Date: Wed, 17 May 2023 14:29:16 +0000
Message-ID: <232430.rc1196614167@nixpkgs.nixlore.dev>
In-Reply-To: <232430.patch.f4924a07589f@nixpkgs.nixlore.dev>
References: <232430@nixpkgs.nixlore.dev> <232430.patch.f4924a07589f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232430#discussion_r1196614167
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/goflow2/default.nix b/pkgs/tools/networking/goflow2/default.nix
> @@ -0,0 +1,26 @@
> +{ buildGoModule
> +, fetchFromGitHub
> +, lib

> [Arguments should be listed in the order they are used, with the exception of `lib`, which always goes first.](https://nixos.org/manual/nixpkgs/unstable/#sec-syntax)

```suggestion
{ lib
, buildGoModule
, fetchFromGitHub
```
