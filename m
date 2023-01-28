From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uptime-kuma-api: init at 0.9.0
Date: Sat, 28 Jan 2023 12:24:01 +0000
Message-ID: <212940.rc1089725411@nixpkgs.nixlore.dev>
In-Reply-To: <212940.rc1089719020@nixpkgs.nixlore.dev>
References: <212940@nixpkgs.nixlore.dev> <212940.rc1089719020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212940#discussion_r1089725411
X-GitHub-Login: JulienMalka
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

indeed, your suggestion is working
