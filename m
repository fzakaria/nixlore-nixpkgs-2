From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] kns: init @ 86502949c31432bd95895cfb26d1c5893c533d5c
Date: Mon, 10 Oct 2022 06:24:53 +0000
Message-ID: <193995.rc990942307@nixpkgs.nixlore.dev>
In-Reply-To: <193995.patch.49eee631f4fb@nixpkgs.nixlore.dev>
References: <193995@nixpkgs.nixlore.dev> <193995.patch.49eee631f4fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193995#discussion_r990942307
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kns/default.nix b/pkgs/applications/networking/cluster/kns/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    owner = "blendle";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "1y7m6ln3xricmrwf8638hqbmnbipfag1c1c04apfd4vcj7sqzm6b";
> +  };
> +
> +  strictDeps = true;
> +  buildInputs = [ bash ];

Not really required. https://nixos.org/manual/nixpkgs/unstable/#sec-tools-of-stdenv
