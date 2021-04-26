From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trezor-suite: 21.2.2 -> 21.4.1
Date: Mon, 26 Apr 2021 08:14:26 +0000
Message-ID: <120671.rc620069601@nixpkgs.nixlore.dev>
In-Reply-To: <120671.patch.30b9625abd59@nixpkgs.nixlore.dev>
References: <120671@nixpkgs.nixlore.dev> <120671.patch.30b9625abd59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120671#discussion_r620069601
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/trezor-suite/default.nix b/pkgs/applications/blockchains/trezor-suite/default.nix
> @@ -7,12 +7,12 @@
> [...]
> -  version = "21.2.2";
> +  version = "21.4.1";
>    name = "${pname}-${version}";
>  
>    src = fetchurl {
>      url = "https://github.com/trezor/${pname}/releases/download/v${version}/Trezor-Suite-${version}-linux-x86_64.AppImage";
> -    sha256 = "0dj3azx9jvxchrpm02w6nkcis6wlnc6df04z7xc6f66fwn6r3kkw";
> +    sha256 = "khkWilBDVhUrO4B+HnKC4hlSRh0ndZbGuC3f6BrCQZw=";

Please don't use base64 hashes. I prefer the original format.
