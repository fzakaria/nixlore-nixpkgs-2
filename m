From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] morgen: init at 2.3.2
Date: Thu, 11 Nov 2021 20:13:11 +0000
Message-ID: <142697.rc747788790@nixpkgs.nixlore.dev>
In-Reply-To: <142697.rc746946957@nixpkgs.nixlore.dev>
References: <142697@nixpkgs.nixlore.dev> <142697.rc746946957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142697#discussion_r747788790
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/morgen/default.nix b/pkgs/applications/office/morgen/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "morgen";
> +  version = "210203";
> +
> +  src = fetchurl {
> +    url = "https://dl.todesktop.com/${version}cqcj00tw1/linux/deb/x64";
> +    sha256 = "sha256-ELSz66Bo492PVBrAxzykWN1q4vx0AAtuO8hi/0Hignk=";

Good catch. I was going to upload it to the archive.org, but found that they offer the URL with the version, so I also changed it.
