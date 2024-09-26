From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sasquatch: 4.4 -> 4.5.1-1
Date: Thu, 26 Sep 2024 21:55:41 +0000
Message-ID: <219169.rc1777773451@nixpkgs.nixlore.dev>
In-Reply-To: <219169.rc1777523377@nixpkgs.nixlore.dev>
References: <219169@nixpkgs.nixlore.dev> <219169.rc1777523377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219169#discussion_r1777773451
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sasquatch/package.nix b/pkgs/by-name/sa/sasquatch/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +  drv = stdenv.mkDerivation rec {
> +    pname = "sasquatch";
> +    version = "4.5.1-4";
> +
> +    src = fetchFromGitHub {
> +      owner = "onekey-sec";
> +      repo = pname;
> +      rev = "${pname}-v${version}";

Uhm dunno... feel free to not merge the commit suggestion.
