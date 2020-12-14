From: "IslandUsurper" <IslandUsurper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qusb2snes: init at 0.7.19.1
Date: Mon, 14 Dec 2020 16:58:17 +0000
Message-ID: <106836.rc542545699@nixpkgs.nixlore.dev>
In-Reply-To: <106836.rc542080344@nixpkgs.nixlore.dev>
References: <106836@nixpkgs.nixlore.dev> <106836.rc542080344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106836#discussion_r542545699
X-GitHub-Login: IslandUsurper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/qusb2snes/default.nix b/pkgs/applications/networking/qusb2snes/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +mkDerivation rec {
> +  pname = "QUsb2snes";
> +  version = "0.7.19.1";
> +
> +  src = fetchTarball {
> +    url = "https://github.com/Skarsnik/QUsb2snes/archive/v${version}.tar.gz";
> +    sha256 = "1fj09sj072j3055dfjfbhzil0hqz2bv3mwv09477iz17bvifhf3k";
> +  };

Ha, didn't expect the hash to be the same, but these two calls seem equivalent in result.
