From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgcrypt: 1.9.4 -> 1.10.1
Date: Tue, 29 Mar 2022 23:37:26 +0000
Message-ID: <166292.rc837992772@nixpkgs.nixlore.dev>
In-Reply-To: <166292.patch.494275558aca@nixpkgs.nixlore.dev>
References: <166292@nixpkgs.nixlore.dev> <166292.patch.494275558aca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166292#discussion_r837992772
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libotr/default.nix b/pkgs/development/libraries/libotr/default.nix
> @@ -9,6 +9,8 @@ stdenv.mkDerivation rec {
>      sha256 = "1x8rliydhbibmzwdbyr7pd7n87m2jmxnqkpvaalnf4154hj1hfwb";
>    };
>  
> +  patches = ./fix-regtest-client.patch;

```suggestion
  patches = [ ./fix-regtest-client.patch ];
```
