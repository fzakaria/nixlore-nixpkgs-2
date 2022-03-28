From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ydotool: minor fixes
Date: Mon, 28 Mar 2022 13:34:13 +0000
Message-ID: <166050.rc836436402@nixpkgs.nixlore.dev>
In-Reply-To: <166050.patch.67ba545c5726@nixpkgs.nixlore.dev>
References: <166050@nixpkgs.nixlore.dev> <166050.patch.67ba545c5726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166050#discussion_r836436402
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/ydotool/default.nix b/pkgs/tools/wayland/ydotool/default.nix
> @@ -11,10 +11,14 @@ stdenv.mkDerivation rec {
> [...]
> -  nativeBuildInputs = [ cmake pkg-config ];
> -  buildInputs = [
> -    scdoc
> -  ];
> +  nativeBuildInputs = [ cmake scdoc ];
> +
> +  # fix call of /usr/bin/kill in the systemd service
> +  # this is used for reloading the service

```suggestion
```
