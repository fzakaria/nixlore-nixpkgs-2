From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcamera: init at 1.0.0
Date: Thu, 08 Jul 2021 11:57:02 +0000
Message-ID: <129387.rc666124967@nixpkgs.nixlore.dev>
In-Reply-To: <129387.rc664958915@nixpkgs.nixlore.dev>
References: <129387@nixpkgs.nixlore.dev> <129387.rc664958915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129387#discussion_r666124967
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcamera/default.nix b/pkgs/development/libraries/libcamera/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +  '';
> +
> +  buildInputs = [
> +    # core requirements
> +    python3Packages.pyyaml
> +    python3Packages.ply
> +    python3Packages.jinja2
> +

It is listed in readme:

> for device hotplug enumeration: [optional]
> 	libudev-dev

(udev is part of systemd)
