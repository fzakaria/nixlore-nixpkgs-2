From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] GNOME Updates
Date: Sat, 05 Nov 2022 17:56:05 +0000
Message-ID: <199709.rc1014671818@nixpkgs.nixlore.dev>
In-Reply-To: <199709.rc1014656152@nixpkgs.nixlore.dev>
References: <199709@nixpkgs.nixlore.dev> <199709.rc1014656152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199709#discussion_r1014671818
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/libgovirt/default.nix b/pkgs/applications/virtualization/libgovirt/default.nix
> @@ -11,13 +11,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "libgovirt";
> -  version = "0.3.8";
> +  version = "0.3.9";

Changed to meson and built

```
nix-build -A libgovirt                                           Sat 05 Nov 2022 11:54:22 AM CST
/nix/store/i21jg13j71z5a9dy97gxwvhkac6i9lh9-libgovirt-0.3.9
```
