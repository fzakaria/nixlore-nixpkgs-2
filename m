From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] g810-led: init at 0.4.2
Date: Wed, 16 Dec 2020 20:00:15 +0000
Message-ID: <92119.rc544584510@nixpkgs.nixlore.dev>
In-Reply-To: <92119.patch.5be3578ed222@nixpkgs.nixlore.dev>
References: <92119@nixpkgs.nixlore.dev> <92119.patch.5be3578ed222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92119#discussion_r544584510
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/g810-led/default.nix b/pkgs/misc/g810-led/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "1ymkp7i7nc1ig2r19wz0pcxfnpawkjkgq7vrz6801xz428cqwmhl";
> +  };
> +
> +  buildInputs = [ hidapi ];
> +
> +  installPhase = ''
> +    install -D bin/g810-led $out/bin/g810-led

Missing hooks.
