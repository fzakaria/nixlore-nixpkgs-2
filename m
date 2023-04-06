From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghosttohugo: init at v0.5.3
Date: Thu, 06 Apr 2023 03:08:26 +0000
Message-ID: <222502.rc1159239359@nixpkgs.nixlore.dev>
In-Reply-To: <222502.patch.727f92f6af82@nixpkgs.nixlore.dev>
References: <222502@nixpkgs.nixlore.dev> <222502.patch.727f92f6af82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222502#discussion_r1159239359
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ghosttohugo/default.nix b/pkgs/applications/misc/ghosttohugo/default.nix
> @@ -0,0 +1,26 @@
> +{
> +lib,
> +buildGoModule,
> +fetchFromGitHub,
> +}:

```suggestion
{ lib
, buildGoModule
, fetchFromGitHub
}:
```
