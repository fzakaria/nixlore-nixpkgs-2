From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] time-ghc-modules: init at 1.0.0
Date: Fri, 08 Oct 2021 01:33:44 +0000
Message-ID: <140847.rc724639859@nixpkgs.nixlore.dev>
In-Reply-To: <140847.rc724480161@nixpkgs.nixlore.dev>
References: <140847@nixpkgs.nixlore.dev> <140847.rc724480161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140847#discussion_r724639859
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/time-ghc-modules/default.nix b/pkgs/development/tools/time-ghc-modules/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  version = "1.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "codedownio";
> +    repo = "time-ghc-modules";
> +    rev = version;
> +    sha256 = "sha256:1fa1lz0r8s8q664z4303y3b9jqa6d7wv53bnh7pifj0fm45xqznp";
> +    fetchSubmodules = true;

Done
