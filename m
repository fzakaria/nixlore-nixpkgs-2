From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pacproxy: init at 2.0.5
Date: Sun, 04 Jun 2023 01:07:05 +0000
Message-ID: <235860.rc1216012590@nixpkgs.nixlore.dev>
In-Reply-To: <235860.patch.0d394b14280f@nixpkgs.nixlore.dev>
References: <235860@nixpkgs.nixlore.dev> <235860.patch.0d394b14280f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235860#discussion_r1216012590
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pacproxy/default.nix b/pkgs/tools/networking/pacproxy/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    repo = "pacproxy";
> +    rev = "v${version}";
> +    hash = "sha256-oDSptPihrDIiTCgcP4t2J3vJBNGMViyPAAmBv4ynLNU=";
> +  };
> +
> +  vendorHash = "sha256-0Go+xwzaT1qt+cJfcPkC8ft3eB/OZCvOi2Pnn/A/rtQ=";
> +
> +  meta = with lib; {

Would you please add the changelog to the mata?
