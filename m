From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trezor-suite: 21.2.2 -> 21.4.1
Date: Mon, 26 Apr 2021 13:08:19 +0000
Message-ID: <120671.rc620278882@nixpkgs.nixlore.dev>
In-Reply-To: <120671.rc620069601@nixpkgs.nixlore.dev>
References: <120671@nixpkgs.nixlore.dev> <120671.rc620069601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120671#discussion_r620278882
X-GitHub-Login: ethancedwards8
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

I got that hash after inserting 52 0's, building it, and replacing the 0's with the suggested hash. 

Can I use nix-prefetch-url to get the correct hash or should I use something else?
