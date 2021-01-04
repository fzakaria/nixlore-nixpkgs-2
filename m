From: "eduardosm" <eduardosm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] masterpdfeditor4: init at 4.3.89
Date: Mon, 04 Jan 2021 14:59:56 +0000
Message-ID: <108221.rc551367827@nixpkgs.nixlore.dev>
In-Reply-To: <108221.rc551152178@nixpkgs.nixlore.dev>
References: <108221@nixpkgs.nixlore.dev> <108221.rc551152178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108221#discussion_r551367827
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/masterpdfeditor4/default.nix b/pkgs/applications/misc/masterpdfeditor4/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  buildInputs = [ qtbase qtsvg sane-backends stdenv.cc.cc ];
> +
> +  dontStrip = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    p=$out/opt/masterpdfeditor4

The original masterpdfeditor has this, but I renamed it.
