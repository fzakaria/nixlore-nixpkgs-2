From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marl: init at 1.0.0
Date: Sun, 06 Dec 2020 06:11:00 +0000
Message-ID: <106042.rc536966356@nixpkgs.nixlore.dev>
In-Reply-To: <106042.patch.e9293077ff02@nixpkgs.nixlore.dev>
References: <106042@nixpkgs.nixlore.dev> <106042.patch.e9293077ff02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106042#discussion_r536966356
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/marl/default.nix b/pkgs/development/libraries/marl/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  # Turn on the flag to install after building the library.
> +  cmakeFlags = ["-DMARL_INSTALL=ON"];
> +
> +  meta = with stdenv.lib; {

missing maintainers
