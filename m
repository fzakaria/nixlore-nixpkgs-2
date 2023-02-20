From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixelpulse2: init at 1.0.5
Date: Mon, 20 Feb 2023 20:35:27 +0000
Message-ID: <217223.rc1112302703@nixpkgs.nixlore.dev>
In-Reply-To: <217223.patch.e588d640718b@nixpkgs.nixlore.dev>
References: <217223@nixpkgs.nixlore.dev> <217223.patch.e588d640718b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217223#discussion_r1112302703
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libsmu/libsmu-pc.patch b/pkgs/development/libraries/libsmu/libsmu-pc.patch
> @@ -0,0 +1,14 @@
> [...]
> ++++ b/dist/libsmu.pc.cmakein
> +@@ -1,7 +1,7 @@
> + prefix=@CMAKE_INSTALL_PREFIX@
> + exec_prefix=${prefix}
> +-libdir=${prefix}/@CMAKE_INSTALL_LIBDIR@
> +-includedir=${prefix}/@CMAKE_INSTALL_INCLUDEDIR@
> ++libdir=@CMAKE_INSTALL_FULL_LIBDIR@
> ++includedir=@CMAKE_INSTALL_FULL_INCLUDEDIR@

Would be great to upstream this
