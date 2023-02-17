From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edl: init at unstable-2022-09-07
Date: Fri, 17 Feb 2023 09:24:09 +0000
Message-ID: <216708.rc1109509083@nixpkgs.nixlore.dev>
In-Reply-To: <216708.patch.76c796628de6@nixpkgs.nixlore.dev>
References: <216708@nixpkgs.nixlore.dev> <216708.patch.76c796628de6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216708#discussion_r1109509083
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/edl/default.nix b/pkgs/development/embedded/edl/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    owner = "bkerler";
> +    repo = "edl";
> +    rev = "f6b94da5faa003b48d24a5f4a8f0b8495626fd5b";
> +    fetchSubmodules = true;
> +    hash = "sha256-bxnRy+inWNArE2gUA/qDPy7NKvqBm43sbxdIaTc9N28=";
> +  };
> +  postPatch = ''
> +    sed -i '/'usb'/d' setup.py

Please add a comment what this patch does and why it is necessary
