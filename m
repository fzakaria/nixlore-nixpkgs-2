From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3-openvino: init at 2021.2
Date: Fri, 12 Mar 2021 23:42:00 +0000
Message-ID: <116114.rc593509371@nixpkgs.nixlore.dev>
In-Reply-To: <116114.patch.2d25c6fbf2d0@nixpkgs.nixlore.dev>
References: <116114@nixpkgs.nixlore.dev> <116114.patch.2d25c6fbf2d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116114#discussion_r593509371
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openvino/default.nix b/pkgs/development/libraries/openvino/default.nix
> @@ -0,0 +1,125 @@
> [...]
> +  onnx_src = fetchgit {
> +    url = "https://github.com/onnx/onnx";
> +    rev = "v1.8.1";
> +    sha256 = "hi+KvPtOYhv+Ildcs8Iwgwy+1IjD/UfS82ay7HJ1oz0=";
> +  };
> +
> +  my_py = python.withPackages (ps: with ps; [
> +  ]);

Did you miss some packages here?
