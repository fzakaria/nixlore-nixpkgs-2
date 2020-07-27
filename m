From: "loafofpiecrust" <loafofpiecrust@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] farge: init at 1.0.8
Date: Mon, 27 Jul 2020 18:26:22 +0000
Message-ID: <93793.rc461085005@nixpkgs.nixlore.dev>
In-Reply-To: <93793.rc460728201@nixpkgs.nixlore.dev>
References: <93793@nixpkgs.nixlore.dev> <93793.rc460728201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93793#discussion_r461085005
X-GitHub-Login: loafofpiecrust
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

I added them as propagated because farge needs these programs on path at runtime, and my impression of the difference is that `buildInputs` doesn't do this. Maybe I misunderstand the difference?
