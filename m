From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] atuin: set broken for aarch64-darwin
Date: Tue, 07 Dec 2021 19:18:32 +0000
Message-ID: <148544.rc764293621@nixpkgs.nixlore.dev>
In-Reply-To: <148544.patch.7e642ca14789@nixpkgs.nixlore.dev>
References: <148544@nixpkgs.nixlore.dev> <148544.patch.7e642ca14789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148544#discussion_r764293621
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/atuin/default.nix b/pkgs/tools/misc/atuin/default.nix
> @@ -27,5 +27,6 @@ rustPlatform.buildRustPackage rec {
>      homepage = "https://github.com/ellie/atuin";
>      license = licenses.mit;
>      maintainers = [ maintainers.onsails ];
> +    broken = stdenv.isDarwin && stdenv.isAarch64

```suggestion
    broken = stdenv.isDarwin && stdenv.isAarch64;
```
