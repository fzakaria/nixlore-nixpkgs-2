From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3-openvino: init at 2021.2
Date: Sat, 13 Mar 2021 00:30:39 +0000
Message-ID: <116114.rc593526309@nixpkgs.nixlore.dev>
In-Reply-To: <116114.rc593509262@nixpkgs.nixlore.dev>
References: <116114@nixpkgs.nixlore.dev> <116114.rc593509262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116114#discussion_r593526309
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openvino/default.nix b/pkgs/development/libraries/openvino/default.nix
> @@ -0,0 +1,125 @@
> [...]
> +, protobuf
> +, tbb
> +, opencv
> +, unzip
> +, shellcheck
> +, python
> +, cython ? null
> +, pybind11 ? null

Without that when building openvino without python bindings it won't build
