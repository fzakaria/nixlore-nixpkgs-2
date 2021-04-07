From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3-openvino: init at 2021.2
Date: Wed, 07 Apr 2021 23:12:18 +0000
Message-ID: <116114.rc609132320@nixpkgs.nixlore.dev>
In-Reply-To: <116114.rc593509262@nixpkgs.nixlore.dev>
References: <116114@nixpkgs.nixlore.dev> <116114.rc593509262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116114#discussion_r609132320
X-GitHub-Login: SuperSandro2000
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

If we use with python.pkgs those are no longer required.
