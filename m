From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpv-unwrapped: 0.34.1 -> 0.35.0
Date: Tue, 15 Nov 2022 14:03:17 +0000
Message-ID: <200914.rc1022825362@nixpkgs.nixlore.dev>
In-Reply-To: <200914.patch.5883f9811c3f@nixpkgs.nixlore.dev>
References: <200914@nixpkgs.nixlore.dev> <200914.patch.5883f9811c3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200914#discussion_r1022825362
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
> @@ -226,6 +215,6 @@ in stdenv.mkDerivation rec {
>      '';
>      license = licenses.gpl2Plus;
>      maintainers = with maintainers; [ AndersonTorres fpletz globin ma27 tadeokondrak ];
> -    platforms = platforms.darwin ++ platforms.linux;
> +    platforms = platforms.unix;

```suggestion
    platforms = platforms.unix;
    broken = stdenv.isDarwin;
```
