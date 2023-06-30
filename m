From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] airbuddy: init at 2.6.3
Date: Fri, 30 Jun 2023 06:11:33 +0000
Message-ID: <240625.rc1247475050@nixpkgs.nixlore.dev>
In-Reply-To: <240625.patch.e0e729b300eb@nixpkgs.nixlore.dev>
References: <240625@nixpkgs.nixlore.dev> <240625.patch.e0e729b300eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240625#discussion_r1247475050
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/airbuddy/default.nix b/pkgs/os-specific/darwin/airbuddy/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +stdenvNoCC.mkDerivation rec {
> +  pname = "airbuddy";
> +  version = "2.6.3";
> +
> +  src = fetchurl {
> +    name = "AirBuddy.dmg";
> +    url = "https://download.airbuddy.app/WebDownload/AirBuddy_v${version}.dmg";
> +    sha256 = "sha256-q/Mbkm90ptIkdTLV2KDT9CM2Hsxnkway5Fw0F6d7Tqc=";

```suggestion
    hash = "sha256-q/Mbkm90ptIkdTLV2KDT9CM2Hsxnkway5Fw0F6d7Tqc=";
```
