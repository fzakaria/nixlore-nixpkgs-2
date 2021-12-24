From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gt: init at 2021-09-30
Date: Fri, 24 Dec 2021 12:46:44 +0000
Message-ID: <151919.rc775004952@nixpkgs.nixlore.dev>
In-Reply-To: <151919.patch.eb5e5f139d83@nixpkgs.nixlore.dev>
References: <151919@nixpkgs.nixlore.dev> <151919.patch.eb5e5f139d83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151919#discussion_r775004952
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libusbgx/default.nix b/pkgs/development/libraries/libusbgx/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  };
> +  nativeBuildInputs = [ autoreconfHook pkg-config ];
> +  buildInputs = [ libconfig ];
> +  meta = {
> +    description = "A C library encapsulating the kernel USB gadget-configfs userspace API functionality";
> +    license = with lib.licenses; [
> +      lgpl21Plus # library
> +      gpl2Plus # examples

Are we packaging example code?
