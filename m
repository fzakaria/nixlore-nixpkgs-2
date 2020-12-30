From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chiaki: 1.3.0 -> 2.0.1 & touchpad support
Date: Wed, 30 Dec 2020 18:55:04 +0000
Message-ID: <107983.rc550294136@nixpkgs.nixlore.dev>
In-Reply-To: <107983.patch.b5a0c7466c28@nixpkgs.nixlore.dev>
References: <107983@nixpkgs.nixlore.dev> <107983.patch.b5a0c7466c28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107983#discussion_r550294136
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/chiaki/default.nix b/pkgs/games/chiaki/default.nix
> @@ -1,23 +1,26 @@
> [...]
> -    repo = "chiaki";
>      fetchSubmodules = true;
> -    sha256 = "07w7srxxr8zjp91p5n1sqf4j8lljfrm78lz1m15s2nzlm579015h";
> +    sha256 = "0l532i9j6wmzbxqx7fg69kgfd1zy1r1wlw6f756vpxpgswivi892";
>    };
>  
>    nativeBuildInputs = [
>      cmake pkgconfig protobuf python3Packages.python python3Packages.protobuf

```suggestion
    cmake pkg-config protobuf python3Packages.python python3Packages.protobuf
```
