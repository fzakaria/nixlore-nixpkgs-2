From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uptime-kuma-api: init at 0.9.0
Date: Sat, 28 Jan 2023 11:21:50 +0000
Message-ID: <212940.rc1089719020@nixpkgs.nixlore.dev>
In-Reply-To: <212940.patch.be5a659a1a2c@nixpkgs.nixlore.dev>
References: <212940@nixpkgs.nixlore.dev> <212940.patch.be5a659a1a2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212940#discussion_r1089719020
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uptime-kuma-api/default.nix b/pkgs/development/python-modules/uptime-kuma-api/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    pname = "uptime_kuma_api";
> +    inherit version;
> +    hash = "sha256-nbRBsG4Mietd6kcrvpbTbWUP0SMRXbW4mWme1G5n3ks=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    python-socketio
> +    websocket-client

why is this needed?
maybe you want `python-socketio.optional.client` or something like this?
