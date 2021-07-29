From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darkice: 1.3 -> 1.4
Date: Thu, 29 Jul 2021 10:49:13 +0000
Message-ID: <131853.rc679041696@nixpkgs.nixlore.dev>
In-Reply-To: <131853.rc678991318@nixpkgs.nixlore.dev>
References: <131853@nixpkgs.nixlore.dev> <131853.rc678991318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131853#discussion_r679041696
X-GitHub-Login: globin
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

The repository is obviously a direct copy of the old SVN repo, this seems to be the better option.
