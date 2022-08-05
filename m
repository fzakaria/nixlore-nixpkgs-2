From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.bbswitch: 0.8 -> unstable-2021-11-29
Date: Fri, 05 Aug 2022 13:23:07 +0000
Message-ID: <179644.rc938808175@nixpkgs.nixlore.dev>
In-Reply-To: <179644.patch.7ee214f8e36e@nixpkgs.nixlore.dev>
References: <179644@nixpkgs.nixlore.dev> <179644.patch.7ee214f8e36e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179644#discussion_r938808175
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bbswitch/default.nix b/pkgs/os-specific/linux/bbswitch/default.nix
> @@ -13,18 +13,14 @@ stdenv.mkDerivation {
>    src = fetchFromGitHub {
>      owner = "Bumblebee-Project";
>      repo = "bbswitch";
> -    rev = "v${version}";
> -    hash = "sha256-FHC8myKnouNDERVds2QCJj1ZstjHrOzFpb+FDiSBjL4=";
> +    rev = "23891174a80ea79c7720bcc7048a5c2bfcde5cd9";

```suggestion
    # https://github.com/Bumblebee-Project/bbswitch/tree/develop
    rev = "23891174a80ea79c7720bcc7048a5c2bfcde5cd9";
```
