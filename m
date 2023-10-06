From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soundconverter: 4.0.3 -> 4.0.4
Date: Fri, 06 Oct 2023 12:59:47 +0000
Message-ID: <259343.rc1348691737@nixpkgs.nixlore.dev>
In-Reply-To: <259343.patch.d06891f887c5@nixpkgs.nixlore.dev>
References: <259343@nixpkgs.nixlore.dev> <259343.patch.d06891f887c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259343#discussion_r1348691737
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/soundconverter/default.nix b/pkgs/applications/audio/soundconverter/default.nix
> @@ -7,11 +7,11 @@
> [...]
>    pname = "soundconverter";
> -  version = "4.0.3";
> +  version = "4.0.4";
>  
>    src = fetchurl {
>      url = "https://launchpad.net/soundconverter/trunk/${version}/+download/${pname}-${version}.tar.gz";
> -    sha256 = "sha256-hzIG/4LD3705erPYvXb7uoRwF9LtKKIKB3jrhpYMsZ0=";
> +    sha256 = "sha256-15TeNxFQzE6pzADuBN8jEzpPPna4pt0x4GXsaxi0gr4=";

(non-blocking)
```suggestion
    hash = "sha256-15TeNxFQzE6pzADuBN8jEzpPPna4pt0x4GXsaxi0gr4=";
```
