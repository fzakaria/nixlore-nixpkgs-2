From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] taxi: init at 6.1.1
Date: Mon, 27 Jun 2022 21:47:26 +0000
Message-ID: <179375.rc907825799@nixpkgs.nixlore.dev>
In-Reply-To: <179375.patch.55a75ebc4487@nixpkgs.nixlore.dev>
References: <179375@nixpkgs.nixlore.dev> <179375.patch.55a75ebc4487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179375#discussion_r907825799
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/taxi/default.nix b/pkgs/development/python-modules/taxi/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit version;
> +    pname = "taxi";
> +    sha256 = "b2562ed58bd6eae7896f4f8e48dbee9845cd2d452b26dd15c26f839b4864cb02";
> +  };
> +
> +  doCheck = false;

Can you add a comment explaining why the tests have to be disabled? 
It would make things easier for future maintainers
