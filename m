From: "laikq" <laikq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] farge: init at 1.0.8
Date: Mon, 27 Jul 2020 08:29:10 +0000
Message-ID: <93793.rc460728201@nixpkgs.nixlore.dev>
In-Reply-To: <93793.patch.3317b289b976@nixpkgs.nixlore.dev>
References: <93793@nixpkgs.nixlore.dev> <93793.patch.3317b289b976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93793#discussion_r460728201
X-GitHub-Login: laikq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/farge/default.nix b/pkgs/applications/graphics/farge/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "sdushantha";
> +    repo = "farge";
> +    rev = "f8fa80f7bebc174ab38efb02292b4d0dec03a7dc";
> +    sha256 = "08z7dgc3wygl6s922s4gsi2fkrfmghzy82ivnivxr293b9mll7ar";
> +  };
> +
> +  propagatedBuildInputs = with pkgs;

Also, is there a reason this isn't `buildInputs`? I don't see why these inputs should be propagated...
