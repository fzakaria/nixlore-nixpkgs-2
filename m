From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sssd: 1.16.5 -> 2.6.0, fix broken build
Date: Fri, 29 Oct 2021 15:45:01 +0000
Message-ID: <143648.rc739342720@nixpkgs.nixlore.dev>
In-Reply-To: <143648.patch.676571688770@nixpkgs.nixlore.dev>
References: <143648@nixpkgs.nixlore.dev> <143648.patch.676571688770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143648#discussion_r739342720
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sssd/default.nix b/pkgs/os-specific/linux/sssd/default.nix
> @@ -102,6 +94,6 @@ stdenv.mkDerivation rec {
>      changelog = "https://sssd.io/release-notes/sssd-${version}.html";
>      license = licenses.gpl3Plus;
>      platforms = platforms.linux;
> -    maintainers = [ maintainers.e-user ];
> +    maintainers = with maintainers; [ e-user illustris ];

Great that you are using the short syntax here.
