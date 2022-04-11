From: "yuuyins" <yuuyins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] telegram-bot-api: init at 5.7
Date: Mon, 11 Apr 2022 15:07:21 +0000
Message-ID: <168273.rc847434149@nixpkgs.nixlore.dev>
In-Reply-To: <168273.patch.7603cb807f7c@nixpkgs.nixlore.dev>
References: <168273@nixpkgs.nixlore.dev> <168273.patch.7603cb807f7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168273#discussion_r847434149
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/telegram-bot-api/default.nix b/pkgs/servers/telegram-bot-api/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "telegram-bot-api";
> +  version = "5.7";
> +  src = fetchgit {
> +    url = "https://github.com/tdlib/telegram-bot-api.git";
> +    rev = "c57b04c4c8c4e8d8bb6fdd0bd3bfb5b93b9d8f05";
> +    sha256 = "sha256-WetzX8GBdwQAnnZjek+W4v+QN1aUFdlvs+Jv6n1B+eY=";
> +  };

use fetchFromGitHub instead. see example https://github.com/NixOS/nixpkgs/blob/9b0ef251b34bdd05179e4b81537c893bcfc855d5/pkgs/applications/science/engineering/brmodelo/default.nix#L16

and put a empty new line between src and version, and src and nativebuildinputs..
