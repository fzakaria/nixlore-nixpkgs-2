From: "cfsmp3" <cfsmp3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libprom: init at 0.1.1
Date: Thu, 18 Jun 2020 05:55:41 +0000
Message-ID: <90706.rc441984207@nixpkgs.nixlore.dev>
In-Reply-To: <90706.rc441974891@nixpkgs.nixlore.dev>
References: <90706@nixpkgs.nixlore.dev> <90706.rc441974891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90706#discussion_r441984207
X-GitHub-Login: cfsmp3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libprom/default.nix b/pkgs/development/libraries/libprom/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    sha256 = "0g69s24xwrv5974acshrhnp6i8rpby8c6bhz15m3d8kpgjw3cm8f";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +  doCheck = false;
> +
> +  patches = [
> +    ./prometheus-client-c-0.1.1.patch

Done.
