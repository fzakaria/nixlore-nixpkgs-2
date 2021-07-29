From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darkice: 1.3 -> 1.4
Date: Thu, 29 Jul 2021 09:37:04 +0000
Message-ID: <131853.rc678991318@nixpkgs.nixlore.dev>
In-Reply-To: <131853.patch.2e7a38fdac15@nixpkgs.nixlore.dev>
References: <131853@nixpkgs.nixlore.dev> <131853.patch.2e7a38fdac15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131853#discussion_r678991318
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/darkice/default.nix b/pkgs/tools/audio/darkice/default.nix
> @@ -5,11 +5,11 @@
> [...]
>    pname = "darkice";
> -  version = "1.3";
> +  version = "1.4";
>  
>    src = fetchurl {
> -    url = "mirror://sourceforge/darkice/${version}/darkice-${version}.tar.gz";
> -    sha256 = "1rlxds7ssq7nk2in4s46xws7xy9ylxsqgcz85hxjgh17lsm0y39c";
> +    url = "https://github.com/rafael2k/darkice/releases/download/v${version}/darkice-${version}.tar.gz";

Why are we not fetching the source archive?
