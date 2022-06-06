From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binbloom: init at 2.0
Date: Mon, 06 Jun 2022 08:26:49 +0000
Message-ID: <176521.rc889931211@nixpkgs.nixlore.dev>
In-Reply-To: <176521.patch.0c127705a0c5@nixpkgs.nixlore.dev>
References: <176521@nixpkgs.nixlore.dev> <176521.patch.0c127705a0c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176521#discussion_r889931211
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/binbloom/default.nix b/pkgs/tools/security/binbloom/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    owner = "quarkslab";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-UiKiDey/pHtJDr4UYqt+T/TneKig5tT8YU2u98Ttjmo=";
> +  };
> +
> +  nativeBuildInputs = [ autoreconfHook ];
> +  buildInputs = [ ];

I think this can be omitted.
