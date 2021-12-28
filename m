From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k40-whisperer: init at 0.59
Date: Tue, 28 Dec 2021 19:40:44 +0000
Message-ID: <152471.rc776048783@nixpkgs.nixlore.dev>
In-Reply-To: <152471.patch.78626c8200de@nixpkgs.nixlore.dev>
References: <152471@nixpkgs.nixlore.dev> <152471.patch.78626c8200de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152471#discussion_r776048783
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/k40-whisperer/default.nix b/pkgs/applications/misc/k40-whisperer/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +  buildPhase = "";
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    mkdir -p $out/lib/udev/rules.d
> +
> +    ln -s ${udevRule} $out/lib/udev/rules.d/97-k40-whisperer.rules

`programs.k40-whisperer.enable` when? :wink:
