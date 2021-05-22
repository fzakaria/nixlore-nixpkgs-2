From: "iagocq" <iagocq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] adguardhome: add support for platforms other than x86_64-linux
Date: Sat, 22 May 2021 13:54:46 +0000
Message-ID: <124026.rc637406936@nixpkgs.nixlore.dev>
In-Reply-To: <124026.rc637405585@nixpkgs.nixlore.dev>
References: <124026@nixpkgs.nixlore.dev> <124026.rc637405585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124026#discussion_r637406936
X-GitHub-Login: iagocq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/adguardhome/default.nix b/pkgs/servers/adguardhome/default.nix
> @@ -16,8 +13,8 @@ stdenv.mkDerivation rec {
>    meta = with lib; {
>      homepage = "https://github.com/AdguardTeam/AdGuardHome";
>      description = "Network-wide ads & trackers blocking DNS server";
> -    platforms = platforms.linux;
> -    maintainers = with maintainers; [ numkem ];
> +    platforms = platforms.all;
> +    maintainers = with maintainers; [ numkem iagoq ];
>      license = licenses.gpl3;

It's gpl3Only apparently. No mentions of later versions in their repository.
