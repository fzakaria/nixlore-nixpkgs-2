From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libsearpc: build python3 package
Date: Tue, 13 Apr 2021 21:20:14 +0000
Message-ID: <119366.rc612784222@nixpkgs.nixlore.dev>
In-Reply-To: <119366.patch.0adaf8e09c09@nixpkgs.nixlore.dev>
References: <119366@nixpkgs.nixlore.dev> <119366.patch.0adaf8e09c09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119366#discussion_r612784222
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libsearpc/default.nix b/pkgs/development/libraries/libsearpc/default.nix
> @@ -11,19 +12,15 @@ stdenv.mkDerivation rec {
>      sha256 = "18i5zvrp6dv6vygxx5nc93mai2p2x786n5lnf5avrin6xiz2j6hd";
>    };
>  
> -  patches = [ ./libsearpc.pc.patch ];
> -
>    nativeBuildInputs = [ pkg-config ];

```suggestion
  nativeBuildInputs = [ autoreconfHook pkg-config ];
```
