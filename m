From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacevim: init at v1.5.0
Date: Sat, 18 Jul 2020 19:58:56 +0000
Message-ID: <93365.rc456822690@nixpkgs.nixlore.dev>
In-Reply-To: <93365.rc456786540@nixpkgs.nixlore.dev>
References: <93365@nixpkgs.nixlore.dev> <93365.rc456786540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93365#discussion_r456822690
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/spacevim/default.nix b/pkgs/applications/editors/spacevim/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    # SpaceVim finds them and does not auto download them to
> +    # ~/.cache/vimfiles/repos
> +    vimrcConfig.packages.myVimPackage = with vimPlugins; { start = [ ]; };
> +  };
> +  spacevimdir = writeTextDir "/init.toml" config;
> +in mkDerivation {
> +  name = "spacevim";
> +  src = fetchFromGitHub {

changed
