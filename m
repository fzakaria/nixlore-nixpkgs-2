From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onionshare-gui: add patch to fix qrcode
Date: Sun, 30 Jul 2023 01:08:25 +0000
Message-ID: <246108.rc1278476402@nixpkgs.nixlore.dev>
In-Reply-To: <246108.patch.3d6d095d8492@nixpkgs.nixlore.dev>
References: <246108@nixpkgs.nixlore.dev> <246108.patch.3d6d095d8492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246108#discussion_r1278476402
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/onionshare/default.nix b/pkgs/applications/networking/onionshare/default.nix
> @@ -124,6 +124,7 @@ rec {
>          inherit tor meek obfs4 snowflake;
>          inherit (tor) geoip;
>        })
> +      ./fix-qrcode-gui.patch

shall we use `fetchpatch2` instead of vendoring the patch?
