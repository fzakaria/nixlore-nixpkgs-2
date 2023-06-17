From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tremotesf: init at 2.4.0
Date: Sat, 17 Jun 2023 17:15:02 +0000
Message-ID: <232488.rc1233096847@nixpkgs.nixlore.dev>
In-Reply-To: <232488.rc1233083773@nixpkgs.nixlore.dev>
References: <232488@nixpkgs.nixlore.dev> <232488.rc1233083773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232488#discussion_r1233096847
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/tremotesf/default.nix b/pkgs/applications/networking/p2p/tremotesf/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  pname = "tremotesf";
> +  version = "2.4.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "equeim";
> +    repo = "tremotesf2";
> +    rev = version;
> +    sha256 = "sha256-TKtBgMpCWIUl1bohAKCbTcZX2uaPmzeWut/OeNs/rME=";

sorry missed that :see_no_evil:
