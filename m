From: "zeratax" <zeratax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangohud: init at 0.4.1
Date: Sun, 16 Aug 2020 20:58:40 +0000
Message-ID: <95225.rc471158131@nixpkgs.nixlore.dev>
In-Reply-To: <95225.rc471028937@nixpkgs.nixlore.dev>
References: <95225@nixpkgs.nixlore.dev> <95225.rc471028937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95225#discussion_r471158131
X-GitHub-Login: zeratax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/mangohud/default.nix b/pkgs/tools/graphics/mangohud/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +    repo = "MangoHud";
> +    rev = "acf2d88fbcb7a7a47f957a87d20739c67049bd0d";
> +    sha256 = "0qmprnxrvh8bkn6dnrk22v53am3flpixh046w7ach3pnfck1hpfb";
> +  };
> +
> +  mesonFlags = [
> +    "-Dappend_libdir_mangohud=false"
> +    "-Dwith_xnvctrl=disabled"

should now be resolved, though I don't have the hardware to test if this works with nvidia gpus.
