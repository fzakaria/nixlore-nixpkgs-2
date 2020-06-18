From: "cfsmp3" <cfsmp3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libprom: init at 0.1.1
Date: Thu, 18 Jun 2020 15:34:58 +0000
Message-ID: <90706.rc442317804@nixpkgs.nixlore.dev>
In-Reply-To: <90706.rc442089406@nixpkgs.nixlore.dev>
References: <90706@nixpkgs.nixlore.dev> <90706.rc442089406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90706#discussion_r442317804
X-GitHub-Login: cfsmp3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libprom/default.nix b/pkgs/development/libraries/libprom/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  nativeBuildInputs = [ cmake ];
> +  doCheck = false;
> +
> +  patches = [
> +     # Required so CMAKE_INSTALL_PREFIX is honored, otherwise it
> +     # installs headers in /usr/include (absolute)
> +    ./fix-install-dir.patch

@jtojnar https://github.com/digitalocean/prometheus-client-c/pull/20
