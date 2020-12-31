From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rkrlv2: beta_2 -> beta_3
Date: Thu, 31 Dec 2020 14:26:05 +0000
Message-ID: <108043.rc550493703@nixpkgs.nixlore.dev>
In-Reply-To: <108043.patch.db846ba1b5b5@nixpkgs.nixlore.dev>
References: <108043@nixpkgs.nixlore.dev> <108043.patch.db846ba1b5b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108043#discussion_r550493703
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/rkrlv2/default.nix b/pkgs/applications/audio/rkrlv2/default.nix
> @@ -1,26 +1,25 @@
> [...]
> -  meta = {
> +  meta = with stdenv.lib; {
>      description = "Rakarrak effects ported to LV2";
>      homepage = "https://github.com/ssj71/rkrlv2";
> -    license = stdenv.lib.licenses.gpl3;
> -    maintainers = [ stdenv.lib.maintainers.joelmo ];
> -    platforms = stdenv.lib.platforms.linux;
> +    license = licenses.gpl2;

Only or Plus?
