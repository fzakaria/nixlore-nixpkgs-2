From: "sudosubin" <sudosubin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pretendard: init at 1.3.0
Date: Tue, 17 May 2022 16:40:20 +0000
Message-ID: <173281.rc875041923@nixpkgs.nixlore.dev>
In-Reply-To: <173281.rc874137870@nixpkgs.nixlore.dev>
References: <173281@nixpkgs.nixlore.dev> <173281.rc874137870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173281#discussion_r875041923
X-GitHub-Login: sudosubin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/pretendard/default.nix b/pkgs/data/fonts/pretendard/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +      postFetch = ''
> +        mkdir -p $out/share/fonts/opentype/${typeface}
> +        unzip -j $downloadedFile "*.otf" -d $out/share/fonts/opentype/${typeface}/
> +      '';
> +
> +      meta = with lib; {
> +        homepage = "https://github.com/orioncactus/pretendard";
> +        description = "Pretendard, a system-ui alternative font for all cross-platform.";

Thanks, now `meta.description` is `An alternative font to system-ui for all platforms`
