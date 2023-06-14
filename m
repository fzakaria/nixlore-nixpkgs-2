From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-langservers-extracted: repackage with buildNpmPackage
Date: Wed, 14 Jun 2023 21:08:39 +0000
Message-ID: <234888.rc1230172545@nixpkgs.nixlore.dev>
In-Reply-To: <234888.rc1230150764@nixpkgs.nixlore.dev>
References: <234888@nixpkgs.nixlore.dev> <234888.rc1230150764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234888#discussion_r1230172545
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/vscode-langservers-extracted/default.nix b/pkgs/development/tools/language-servers/vscode-langservers-extracted/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-RLRDEHfEJ2ckn0HTMu0WbMK/o9W20Xwm+XI6kCq57u8=";
> +  };
> +
> +  npmDepsHash = "sha256-QhiSj/DigsI4Bfwmk3wG4lDQOWuDDduc/sfJlXiEoGE=";
> +
> +  prePatch = ''

Done.
