From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steam-acf: init at 0.1.0
Date: Fri, 27 Aug 2021 01:09:34 +0000
Message-ID: <135839.rc697077519@nixpkgs.nixlore.dev>
In-Reply-To: <135839.patch.5230d8951857@nixpkgs.nixlore.dev>
References: <135839@nixpkgs.nixlore.dev> <135839.patch.5230d8951857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135839#discussion_r697077519
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/steam-acf/default.nix b/pkgs/tools/games/steam-acf/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    repo = "acf";
> +    rev = "v${version}";
> +    sha256 = "16q3md7cvdz37pqm1sda81rkjf249xbsrlpdl639r06p7f4nqlc2";
> +  };
> +
> +  cargoSha256 = "0fzlvn0sl7613hpsb7ncykmcl53dgl8rzsg317nwkj2w679q4xq6";
> +
> +  nativeBuildInputs = [ pkg-config ];

I'm really not sure, and can't test it right now.. but you shouldn't need pkg-config if you don't add any other libraries ?
