From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages: init a bunch of libraries for the MirageOS xen target
Date: Tue, 30 Mar 2021 16:25:02 +0000
Message-ID: <118066.rc604249670@nixpkgs.nixlore.dev>
In-Reply-To: <118066.rc604162695@nixpkgs.nixlore.dev>
References: <118066@nixpkgs.nixlore.dev> <118066.rc604162695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118066#discussion_r604249670
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/mirage-xen/pkg-config.patch b/pkgs/development/ocaml-modules/mirage-xen/pkg-config.patch
> @@ -0,0 +1,12 @@
> [...]
> +index a03a217..824c379 100644
> +--- a/lib/bindings/mirage-xen.pc
> ++++ b/lib/bindings/mirage-xen.pc
> +@@ -1,6 +1,4 @@
> +-prefix=${pcfiledir}/../..
> +-exec_prefix=${prefix}
> +-libdir=${exec_prefix}/lib
> ++libdir=${pcfiledir}/../

Oh right, I completely forgot about that. I quickfixed this on a local branch and was meaning to follow up. I'll see what this is all about :)
