From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c2ffi: init at 2021-06-16
Date: Thu, 15 Apr 2021 20:44:10 +0000
Message-ID: <119564.rc614378963@nixpkgs.nixlore.dev>
In-Reply-To: <119564.patch.aaeb941fcc28@nixpkgs.nixlore.dev>
References: <119564@nixpkgs.nixlore.dev> <119564.patch.aaeb941fcc28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119564#discussion_r614378963
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/c2ffi/default.nix b/pkgs/development/tools/misc/c2ffi/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +  llvmPackages = versionSpec.llvmPackages;
> +in
> +
> +llvmPackages.stdenv.mkDerivation rec {
> +  inherit (versionSpec) version;
> +
> +  pname = "c2ffi-" + c2ffiBranch;

```suggestion
  pname = "c2ffi-" + c2ffiBranch;
  inherit (versionSpec) version;
```
