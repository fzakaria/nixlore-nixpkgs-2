From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] or-tools: enable cross-compilation
Date: Fri, 09 Dec 2022 18:09:48 +0000
Message-ID: <205199.rc1044702799@nixpkgs.nixlore.dev>
In-Reply-To: <205199.rc1044249660@nixpkgs.nixlore.dev>
References: <205199@nixpkgs.nixlore.dev> <205199.rc1044249660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205199#discussion_r1044702799
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pybind11/setup-hook.sh b/pkgs/development/python-modules/pybind11/setup-hook.sh
> @@ -0,0 +1,10 @@
> +pybind11PythonConfig () {
> +  cmakeFlagsArray+=(

I'm note sure if I understand you correctly, but yes, this only works for packages that use pybind11's CMake module. For packages that don't use CMake, setting `cmakeFlagsArray` should be harmless.
