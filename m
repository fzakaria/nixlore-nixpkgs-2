From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkterm: init at 1.1.1
Date: Thu, 10 Mar 2022 20:04:44 +0000
Message-ID: <163581.rc824110953@nixpkgs.nixlore.dev>
In-Reply-To: <163581.rc824096853@nixpkgs.nixlore.dev>
References: <163581@nixpkgs.nixlore.dev> <163581.rc824096853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163581#discussion_r824110953
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gtkterm/default.nix b/pkgs/tools/misc/gtkterm/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    owner = "Jeija";
> +    repo = "gtkterm";
> +    rev = "${version}";
> +    sha256 = "0s2cx8w1n8d37pl80gll5h6dyvbqrfcam8l4wmvnqqww9jml6577";
> +  };
> +
> +  nativeBuildInputs = [
> +    meson ninja pkg-config

Interesting, on my system, `Log -> To` works well. Can it be because I run i3 WM and not, for example, Gnome? Anyway, I'll add the hook.
