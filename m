From: "crutonjohn" <crutonjohn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] kns: init @ 86502949c31432bd95895cfb26d1c5893c533d5c
Date: Tue, 24 Jan 2023 03:40:28 +0000
Message-ID: <193995.rc1084789560@nixpkgs.nixlore.dev>
In-Reply-To: <193995.rc990942307@nixpkgs.nixlore.dev>
References: <193995@nixpkgs.nixlore.dev> <193995.rc990942307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193995#discussion_r1084789560
X-GitHub-Login: crutonjohn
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

sorry for the delay on this one, wedding + honeymoon + holidays got me all out of sync.

removed the `buildInputs`.

i tested with and without the `installPhase` and it looks like it _is_ required.
