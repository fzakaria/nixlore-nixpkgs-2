From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] armbian-firmware: init at unstable-2023-09-16
Date: Sat, 23 Sep 2023 14:40:40 +0000
Message-ID: <256265.rc1335020742@nixpkgs.nixlore.dev>
In-Reply-To: <256265.patch.8de99dd1cea4@nixpkgs.nixlore.dev>
References: <256265@nixpkgs.nixlore.dev> <256265.patch.8de99dd1cea4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256265#discussion_r1335020742
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/armbian-firmware/package.nix b/pkgs/by-name/ar/armbian-firmware/package.nix
> @@ -0,0 +1,33 @@
> +{ stdenvNoCC, lib, fetchFromGitHub }:
> +stdenvNoCC.mkDerivation rec {
> +  pname = "armbian-firmware";
> +  version = "unstable-2023-9-16";

```suggestion
  version = "unstable-2023-09-16";
```
