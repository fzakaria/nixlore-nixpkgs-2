From: "KyleOndy" <KyleOndy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-vi-mode: init at 0.8.5
Date: Fri, 19 Nov 2021 02:14:45 +0000
Message-ID: <146272.rc752813782@nixpkgs.nixlore.dev>
In-Reply-To: <146272.rc752616390@nixpkgs.nixlore.dev>
References: <146272@nixpkgs.nixlore.dev> <146272.rc752616390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146272#discussion_r752813782
X-GitHub-Login: KyleOndy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zsh-vi-mode/default.nix b/pkgs/shells/zsh/zsh-vi-mode/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "zsh-vi-mode";
> +  version = "0.8.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "jeffreytse";
> +    repo = "pname";

Good catch.
