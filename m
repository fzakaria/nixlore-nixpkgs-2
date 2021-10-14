From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] packetdrill: pull upstream fix for fno-common tollchains
Date: Thu, 14 Oct 2021 04:51:00 +0000
Message-ID: <141574.rc728632647@nixpkgs.nixlore.dev>
In-Reply-To: <141574.patch.8aad1a4e8d74@nixpkgs.nixlore.dev>
References: <141574@nixpkgs.nixlore.dev> <141574.patch.8aad1a4e8d74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141574#discussion_r728632647
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/packetdrill/default.nix b/pkgs/tools/networking/packetdrill/default.nix
> @@ -9,6 +9,16 @@ stdenv.mkDerivation rec {
>      rev = "68a34fa73cf221e5f52d6fa4f203bcd93062be1b";
>      sha256 = "0djkwb6l2959f44d98vwb092rghf0qmii8391vrpxqb99j6pv4h6";
>    };
> +  patches = [
> +    # Upstream fix for -fno-common tollchains

```suggestion
    # Upstream fix for -fno-common toolchains
```
