From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] CrystFEL: support aarch64-linux and HDF5 on Darwin
Date: Tue, 07 Mar 2023 20:38:33 +0000
Message-ID: <218968.rc1128558605@nixpkgs.nixlore.dev>
In-Reply-To: <218968.patch.d980b918663f@nixpkgs.nixlore.dev>
References: <218968@nixpkgs.nixlore.dev> <218968.patch.d980b918663f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218968#discussion_r1128558605
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/crystfel/add-meson-build.patch b/pkgs/applications/science/physics/crystfel/add-meson-build.patch
> @@ -0,0 +1,116 @@
> +diff --git a/meson.build b/meson.build
> +new file mode 100644
> +index 0000000..8fc0631
> +--- /dev/null
> ++++ b/meson.build
> +@@ -0,0 +1,110 @@
> ++# Meson file for libccp4c (CCP4 core libraries, C part only)

If we add the entire file we can skip the patch part which adds some nice highlighting
