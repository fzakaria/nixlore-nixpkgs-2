From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Tuxedo Control Center
Date: Sun, 05 Dec 2021 11:03:28 +0000
Message-ID: <135841.rc762545327@nixpkgs.nixlore.dev>
In-Reply-To: <135841.rc762513520@nixpkgs.nixlore.dev>
References: <135841@nixpkgs.nixlore.dev> <135841.rc762513520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135841#discussion_r762545327
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tuxedo-control-center/default.nix b/pkgs/os-specific/linux/tuxedo-control-center/default.nix
> @@ -0,0 +1,159 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    nodejs
> +    makeWrapper
> +
> +    # For node-gyp
> +    python

I've changed this to use python3, which works fine as well. No reason to add more dependencies on python2.
