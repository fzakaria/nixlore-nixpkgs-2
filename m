From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] or-tools: enable cross-compilation
Date: Sun, 18 Dec 2022 08:41:58 +0000
Message-ID: <205199.rc1051555019@nixpkgs.nixlore.dev>
In-Reply-To: <205199.rc1044249660@nixpkgs.nixlore.dev>
References: <205199@nixpkgs.nixlore.dev> <205199.rc1044249660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205199#discussion_r1051555019
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pybind11/setup-hook.sh b/pkgs/development/python-modules/pybind11/setup-hook.sh
> @@ -0,0 +1,10 @@
> +pybind11PythonConfig () {
> +  cmakeFlagsArray+=(

I think this is acceptable.
