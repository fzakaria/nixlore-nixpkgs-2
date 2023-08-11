From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ulauncher: 5.15.0 -> 5.15.3
Date: Fri, 11 Aug 2023 15:13:43 +0000
Message-ID: <226452.rc1291468080@nixpkgs.nixlore.dev>
In-Reply-To: <226452.patch.27f5daab06f2@nixpkgs.nixlore.dev>
References: <226452@nixpkgs.nixlore.dev> <226452.patch.27f5daab06f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226452#discussion_r1291468080
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ulauncher/default.nix b/pkgs/applications/misc/ulauncher/default.nix
> @@ -120,6 +120,6 @@ python3Packages.buildPythonApplication rec {
>      homepage = "https://ulauncher.io/";
>      license = licenses.gpl3;
>      platforms = platforms.linux;
> -    maintainers = with maintainers; [ aaronjanse ];
> +    maintainers = with maintainers; [ aaronjanse sebtm ];

Would you please split this change into separate commits?
Thanks!
