From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immersed-vr: init at 9.6
Date: Wed, 11 Oct 2023 06:51:16 +0000
Message-ID: <260362.rc1354272080@nixpkgs.nixlore.dev>
In-Reply-To: <260362.r1670130928@nixpkgs.nixlore.dev>
References: <260362@nixpkgs.nixlore.dev> <260362.r1670130928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260362#discussion_r1354272080
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/immersed-vr/default.nix b/pkgs/applications/misc/immersed-vr/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    hash = "sha256-iA0SQlPktETFXEqCbSoWV9NaWVahkPa6qO4Cfju0aBQ=";
> +  };
> +
> +  extraPkgs = pkgs: with pkgs; [
> +    libthai
> +  ];
> +
> +  meta = with lib; {

Please add `meta.homepage`.
It would be helpful if you could also post a brief description and url in the pull request summary.
