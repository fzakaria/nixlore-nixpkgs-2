From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oil-buku: init at 0.3.2
Date: Wed, 16 Feb 2022 02:26:32 +0000
Message-ID: <160192.rc807480196@nixpkgs.nixlore.dev>
In-Reply-To: <160192.rc807458443@nixpkgs.nixlore.dev>
References: <160192@nixpkgs.nixlore.dev> <160192.rc807458443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160192#discussion_r807480196
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/oil/default.nix b/pkgs/applications/misc/oil/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    sha256 = "1nwas1v0z2sjfab8ada9k9pf4jw4jn79rzmmn4n69xlfzzf4npq6";
> +  };
> +
> +  passthru.updateScript = [ ./update.sh ];
> +
> +  postUnpack = ''
> +    sed -i 's/$LIBDIR/$LOCALLIB/g' oil-${version}/src/oil
> +  '';

This really makes sense, Imma do it.
