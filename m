From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marble-marcher: init at unstable-2019-04-22
Date: Sun, 31 Oct 2021 23:13:16 +0000
Message-ID: <144037.rc739890233@nixpkgs.nixlore.dev>
In-Reply-To: <144037.rc739887084@nixpkgs.nixlore.dev>
References: <144037@nixpkgs.nixlore.dev> <144037.rc739887084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144037#discussion_r739890233
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/MarbleMarcher/default.nix b/pkgs/games/MarbleMarcher/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +  inherit pname version src;
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  buildInputs = [ eigen sfml libglvnd ];
> +
> +  phases = [ "buildPhase" "installPhase" ];
> +

Would you mind to explain to me what “leaf packages” are or point me where to read about them?
