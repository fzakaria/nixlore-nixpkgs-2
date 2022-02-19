From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oil-buku: init at 0.3.2
Date: Sat, 19 Feb 2022 01:16:50 +0000
Message-ID: <160192.rc810425847@nixpkgs.nixlore.dev>
In-Reply-To: <160192.rc807445093@nixpkgs.nixlore.dev>
References: <160192@nixpkgs.nixlore.dev> <160192.rc807445093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160192#discussion_r810425847
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/oil/default.nix b/pkgs/applications/misc/oil/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  postUnpack = ''
> +    sed -i 's/$LIBDIR/$LOCALLIB/g' oil-${version}/src/oil
> +  '';
> +
> +  buildInputs = [ jq peco ];
> +  nativeBuildInputs = [ makeWrapper ];
> +  dontPatchShebangs = true;

I managed to figure it out eventually haha, made the push already!
