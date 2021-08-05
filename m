From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] librem-ec-acpi: init at 0.9.1
Date: Thu, 05 Aug 2021 10:49:36 +0000
Message-ID: <132706.rc683343785@nixpkgs.nixlore.dev>
In-Reply-To: <132706.patch.015095ebc203@nixpkgs.nixlore.dev>
References: <132706@nixpkgs.nixlore.dev> <132706.patch.015095ebc203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132706#discussion_r683343785
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/librem-ec-acpi/default.nix b/pkgs/os-specific/linux/librem-ec-acpi/default.nix
> @@ -0,0 +1,42 @@
> +{ lib, stdenv, fetchFromGitLab, kernel }:
> +let
> +  version = "v0.9.1";

```suggestion
  version = "0.9.1";
```
