From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] usbguard: 0.7.8 -> 1.0.0
Date: Thu, 14 Jan 2021 09:29:53 +0000
Message-ID: <109296.rc557255393@nixpkgs.nixlore.dev>
In-Reply-To: <109296.rc556685657@nixpkgs.nixlore.dev>
References: <109296@nixpkgs.nixlore.dev> <109296.rc556685657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109296#discussion_r557255393
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/usbguard/default.nix b/pkgs/os-specific/linux/usbguard/default.nix
> @@ -12,14 +12,14 @@ with stdenv.lib;
> [...]
>  
>    repo = "https://github.com/USBGuard/usbguard";
>  
>    src = fetchurl {
>      url = "${repo}/releases/download/${pname}-${version}/${pname}-${version}.tar.gz";
> -    sha256 = "1il5immqfxh2cj8wn1bfk7l42inflzgjf07yqprpz7r3lalbxc25";
> +    sha256 = "sha256-VheYbNXdGi0xEEFkihl32DbPTjOkEh1/glmfIUlqvEI=";
>    };

Ok it was easier than expected. `autoreconfHook` seems to have handled things fine without the need for a `preAutoreconf` phase
