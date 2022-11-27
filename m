From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] popura: init at 0.4.6
Date: Sun, 27 Nov 2022 05:15:42 +0000
Message-ID: <203186.rc1032868442@nixpkgs.nixlore.dev>
In-Reply-To: <203186.rc1032865009@nixpkgs.nixlore.dev>
References: <203186@nixpkgs.nixlore.dev> <203186.rc1032865009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203186#discussion_r1032868442
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/popura/default.nix b/pkgs/tools/networking/popura/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    hash = "sha256-iCu6/vD4vgn7aGdwK+OB8ib/QwUwoFuxDUs7vqbTZQc=";
> +  };
> +
> +  vendorHash = "sha256-9lQC35yt1S2uch3qgwNfa/1FHy+Qi1D5Jo7DWNMgU9w=";
> +
> +  meta = with lib; {
> +    description = "Popura ポプラ: alternative Yggdrasil network client";
> +    homepage = "https://popura-network.github.io";

hmm, it does look broken; sad
