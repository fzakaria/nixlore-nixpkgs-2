From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] guile-goblins: init at 0.11.0
Date: Fri, 29 Sep 2023 22:02:13 +0000
Message-ID: <258104.rc1341825013@nixpkgs.nixlore.dev>
In-Reply-To: <258104@nixpkgs.nixlore.dev>
References: <258104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258104#discussion_r1341825013
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-goblins/default.nix b/pkgs/development/guile-modules/guile-goblins/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "guile-goblins";
> +  version = "0.11.0";
> +
> +  src = fetchurl {
> +    url =
> +      "https://spritely.institute/files/releases/guile-goblins/guile-goblins-0.11.0.tar.gz";
> +    sha256 = "d450f7e71bdacaa0b4e283dd82db34f03265e8f56785cf4afc3afe358b7184c5";

Would you mind using `hash` here?
