From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nvme-cli: 1.13 -> 1.14 and remove myself as maintainer
Date: Thu, 22 Apr 2021 09:37:49 +0000
Message-ID: <120088.rc618243940@nixpkgs.nixlore.dev>
In-Reply-To: <120088.rc617919134@nixpkgs.nixlore.dev>
References: <120088@nixpkgs.nixlore.dev> <120088.rc617919134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120088#discussion_r618243940
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvme-cli/default.nix b/pkgs/os-specific/linux/nvme-cli/default.nix
> @@ -35,6 +35,6 @@ stdenv.mkDerivation rec {
>      '';
>      license = licenses.gpl2Plus;
>      platforms = platforms.linux;
> -    maintainers = with maintainers; [ primeos tavyc ];
> +    maintainers = with maintainers; [ tavyc ];

Thank you @Mic92! :)
