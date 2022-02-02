From: "gruve-p" <gruve-p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Electrum-grs: init at 4.1.5
Date: Wed, 02 Feb 2022 13:54:47 +0000
Message-ID: <156565.rc797629213@nixpkgs.nixlore.dev>
In-Reply-To: <156565.rc797519805@nixpkgs.nixlore.dev>
References: <156565@nixpkgs.nixlore.dev> <156565.rc797519805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156565#discussion_r797629213
X-GitHub-Login: gruve-p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/electrum-grs/default.nix b/pkgs/applications/misc/electrum-grs/default.nix
> @@ -0,0 +1,130 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Groestlcoin";
> +    repo = "electrum-grs";
> +    rev = "v${version}";
> +    sha256 = "0wvbjj80r1zxpz24adkicxsdjnv3nciga6rl1wfmky463w03rca2";
> +  };
> +
> +  prePatch = ''

I think it should stay `prePatch` Context: https://github.com/NixOS/nixpkgs/pull/120751
