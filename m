From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Bulk updates
Date: Sun, 09 Jul 2023 23:50:27 +0000
Message-ID: <242545.rc1257570403@nixpkgs.nixlore.dev>
In-Reply-To: <242545.patch.9f12140ca197@nixpkgs.nixlore.dev>
References: <242545@nixpkgs.nixlore.dev> <242545.patch.9f12140ca197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242545#discussion_r1257570403
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/dialog/default.nix b/pkgs/tools/misc/dialog/default.nix
> @@ -35,11 +40,11 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  meta = with lib; {
> +  meta = {
>      homepage = "https://invisible-island.net/dialog/dialog.html";
>      description = "Display dialog boxes from shell";
> -    license = licenses.lgpl21Plus;
> -    maintainers = with maintainers; [ AndersonTorres spacefrogg ];
> +    license = lib.licenses.lgpl21Plus;
> +    maintainers = with lib.maintainers; [ AndersonTorres spacefrogg ];

You don't need to change meta around, it just increases the diff
