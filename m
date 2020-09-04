From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mob: init at v0.0.25
Date: Fri, 04 Sep 2020 20:27:10 +0000
Message-ID: <96854.rc483830937@nixpkgs.nixlore.dev>
In-Reply-To: <96854.patch.d151783b6154@nixpkgs.nixlore.dev>
References: <96854@nixpkgs.nixlore.dev> <96854.patch.d151783b6154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96854#discussion_r483830937
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mob/default.nix b/pkgs/applications/misc/mob/default.nix
> @@ -0,0 +1,22 @@
> +{ buildGoPackage, fetchFromGitHub, stdenv}:

```suggestion
{ lib, buildGoPackage, fetchFromGitHub }:
```
