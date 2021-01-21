From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] docker-buildx: init at 0.5.1
Date: Thu, 21 Jan 2021 04:15:47 +0000
Message-ID: <107302.rc561591734@nixpkgs.nixlore.dev>
In-Reply-To: <107302.patch.e431ff7e2efc@nixpkgs.nixlore.dev>
References: <107302@nixpkgs.nixlore.dev> <107302.patch.e431ff7e2efc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107302#discussion_r561591734
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/buildx.nix b/pkgs/applications/virtualization/docker/buildx.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, buildGoModule, fetchFromGitHub }:

```suggestion
{ stdenv, lib, buildGoModule, fetchFromGitHub }:
```
eval error
