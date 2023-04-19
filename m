From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whatsapp-emoji-linux: init at 2.22.8.79-1
Date: Wed, 19 Apr 2023 19:49:22 +0000
Message-ID: <226690.rc1171787832@nixpkgs.nixlore.dev>
In-Reply-To: <226690.rc1170732313@nixpkgs.nixlore.dev>
References: <226690@nixpkgs.nixlore.dev> <226690.rc1170732313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226690#discussion_r1171787832
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/whatsapp-emoji/default.nix b/pkgs/data/fonts/whatsapp-emoji/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +}:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "whatsapp-emoji-linux";
> +  version = "2.22.8.79-1";
> +
> +  src = fetchFromGitHub {
> +    rev = "refs/tags/2.22.8.79-1";

Version parametrization and pname deparametrization
