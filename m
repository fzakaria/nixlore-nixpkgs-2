From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacevim: init at v1.5.0
Date: Mon, 20 Jul 2020 20:51:49 +0000
Message-ID: <93365.rc457684305@nixpkgs.nixlore.dev>
In-Reply-To: <93365.rc456686539@nixpkgs.nixlore.dev>
References: <93365@nixpkgs.nixlore.dev> <93365.rc456686539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93365#discussion_r457684305
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/spacevim/default.nix b/pkgs/applications/editors/spacevim/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  spacevimdir = writeTextDir "/init.toml" config;
> +
> +  spacevim = mkDerivation {
> +    name = "spacevim";
> +    src = fetchFromGitHub {
> +      owner = "SpaceVim";
> +      repo = "SpaceVim";
> +      rev = "c937c0e2fd37207c36c8c5e53b36c41d7222fee6";

Looks like it hasn't been decided yet @Ma27 ; hoping we can just come back to this afterwards. 
It will be a small fixup.
