From: "majiru" <majiru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waylogout: init at unstable-2023-06-09
Date: Fri, 14 Jul 2023 08:16:54 +0000
Message-ID: <242774.rc1263443998@nixpkgs.nixlore.dev>
In-Reply-To: <242774.rc1263382624@nixpkgs.nixlore.dev>
References: <242774@nixpkgs.nixlore.dev> <242774.rc1263382624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242774#discussion_r1263443998
X-GitHub-Login: majiru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/waylogout/default.nix b/pkgs/tools/wayland/waylogout/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +, wayland-protocols
> +, libxkbcommon
> +, cairo
> +, gdk-pixbuf
> +, scdoc
> +}:
> +
> +stdenv.mkDerivation rec {

It appears to me that the 'rec' attribute isn't being used here for anything, and instead could be removed altogether.
