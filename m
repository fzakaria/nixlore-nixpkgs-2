From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] filebot: init at 4.9.1
Date: Tue, 08 Sep 2020 21:56:57 +0000
Message-ID: <97298.rc485218354@nixpkgs.nixlore.dev>
In-Reply-To: <97298.rc484937368@nixpkgs.nixlore.dev>
References: <97298@nixpkgs.nixlore.dev> <97298.rc484937368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97298#discussion_r485218354
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/filebot/default.nix b/pkgs/applications/video/filebot/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    sha256 = "0l496cz703mjymjhgmyrkqbfld1bz53pdsbkx00h9a267j22fkms";
> +  };
> +
> +  unpackPhase = ''tar xvf $src'';
> +
> +  nativeBuildInputs = [ makeWrapper autoPatchelfHook ];
> +
> +  buildInputs = [ stdenv.cc.cc.lib zlib libzen libmediainfo curlWithGnuTls libmms glib ];

It indeed works without it.
