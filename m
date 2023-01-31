From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] w_scan2: init at 1.0.14
Date: Tue, 31 Jan 2023 01:20:10 +0000
Message-ID: <213667.rc1091328143@nixpkgs.nixlore.dev>
In-Reply-To: <213667.patch.2843cd434ead@nixpkgs.nixlore.dev>
References: <213667@nixpkgs.nixlore.dev> <213667.patch.2843cd434ead@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213667#discussion_r1091328143
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/w_scan2/default.nix b/pkgs/applications/video/w_scan2/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "A small channel scan tool which generates ATSC, DVB-C, DVB-S/S2 and DVB-T/T2 channels.conf files";
> +    homepage = "https://github.com/stefantalpalaru/w_scan2";
> +    platforms = lib.platforms.linux;
> +    maintainers = with lib.maintainers; [ _0x4A6F ] ;
> +    license = lib.licenses.gpl2;

Use `gpl2Only` or `gpl2Plus` as appropriate, `gpl2` is deprecated.
