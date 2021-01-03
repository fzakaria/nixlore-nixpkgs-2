From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libschrift: init at 0.9.1
Date: Sun, 03 Jan 2021 22:48:48 +0000
Message-ID: <107285.rc551064418@nixpkgs.nixlore.dev>
In-Reply-To: <107285.rc551057668@nixpkgs.nixlore.dev>
References: <107285@nixpkgs.nixlore.dev> <107285.rc551057668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107285#discussion_r551064418
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libschrift/default.nix b/pkgs/development/libraries/libschrift/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace config.mk \
> +      --replace "PREFIX = /usr/local" "PREFIX = $out"
> +  '';
> +
> +  buildPhase = "make libschrift.a";

Resolved.
