From: "hyphenrf" <hyphenrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitmask-vpn: install the app's icon
Date: Sat, 16 Apr 2022 23:54:52 +0000
Message-ID: <168904.rc851683298@nixpkgs.nixlore.dev>
In-Reply-To: <168904.rc851680183@nixpkgs.nixlore.dev>
References: <168904@nixpkgs.nixlore.dev> <168904.rc851680183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168904#discussion_r851683298
X-GitHub-Login: hyphenrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/bitmask-vpn/default.nix b/pkgs/tools/networking/bitmask-vpn/default.nix
> @@ -78,6 +78,9 @@ buildGoModule rec {
>      substituteInPlace providers/vendor.conf \
>        --replace "provider = riseup" "provider = ${provider}"
>  
> +    substituteInPlace $out/share/applications/${provider}-vpn.desktop \
> +      --replace icon ${provider}-vpn

I agree it's more intention-signalling, done!
