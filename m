From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mcomix3: init at 20201123
Date: Wed, 25 Nov 2020 19:56:14 +0000
Message-ID: <104908.rc530612228@nixpkgs.nixlore.dev>
In-Reply-To: <104908.patch.a94fd94d5c45@nixpkgs.nixlore.dev>
References: <104908@nixpkgs.nixlore.dev> <104908.patch.a94fd94d5c45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104908#discussion_r530612228
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/mcomix3/default.nix b/pkgs/applications/graphics/mcomix3/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +    mkdir -p $out/share/{icons/hicolor,man/man1,applications,metainfo,thumbnailers}
> +    mkdir -p $out/bin $libdir
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    ${python3.executable} installer.py --srcdir=mcomix --target=$libdir

Looks like https://github.com/multiSnow/mcomix3/issues/93 still is not resolved :-/
