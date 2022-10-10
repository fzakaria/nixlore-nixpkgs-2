From: "mmxgn" <mmxgn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] ue5: init at 5.0.1
Date: Mon, 10 Oct 2022 06:37:33 +0000
Message-ID: <170443.rc990948597@nixpkgs.nixlore.dev>
In-Reply-To: <170443.patch.19e7106e45c2@nixpkgs.nixlore.dev>
References: <170443@nixpkgs.nixlore.dev> <170443.patch.19e7106e45c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170443#discussion_r990948597
X-GitHub-Login: mmxgn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ue5/wrapper.nix b/pkgs/games/ue5/wrapper.nix
> @@ -0,0 +1,174 @@
> [...]
> +, python2
> +, mono
> +, libgcc
> +, cmake
> +, udev
> +, SDL2
> +, dbus
> +, alsaLib

```suggestion
, alsa-lib
```
