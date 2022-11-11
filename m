From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wordbook: init at unstable-2022-11-02
Date: Fri, 11 Nov 2022 18:04:23 +0000
Message-ID: <194581.rc1020452442@nixpkgs.nixlore.dev>
In-Reply-To: <194581.patch.195f48cb7884@nixpkgs.nixlore.dev>
References: <194581@nixpkgs.nixlore.dev> <194581.patch.195f48cb7884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194581#discussion_r1020452442
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wn/default.nix b/pkgs/development/python-modules/wn/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-TghCKPKLxRTpvojmZi8tPGmU/D2W+weZl64PArAwDCE=";
> +  };
> +
> +  nativeBuildInputs = [ flit-core ];
> +
> +  propagatedBuildInputs = [ requests tomli ];

It is nicer to have one dependency per line, since it makes it easier to use `git blame`.
