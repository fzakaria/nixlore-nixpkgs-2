From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaac: init at 1.0-beta182
Date: Tue, 11 Jul 2023 04:18:39 +0000
Message-ID: <242764.rc1259154690@nixpkgs.nixlore.dev>
In-Reply-To: <242764.patch.fdcf01569371@nixpkgs.nixlore.dev>
References: <242764@nixpkgs.nixlore.dev> <242764.patch.fdcf01569371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242764#discussion_r1259154690
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/yaac/default.nix b/pkgs/applications/radio/yaac/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +      --set _JAVA_OPTIONS '-Dawt.useSystemAAFontSettings=on' \
> +      --set _JAVA_AWT_WM_NONREPARENTING 1
> +  '';
> +
> +  meta = with lib; {
> +    description = "Yet Another APRS Client";
> +    homepage = "https://www.ka2ddo.org/ka2ddo/YAAC.html";
> +    license = licenses.lgpl3Only;

```suggestion
    license = licenses.lgpl3Plus;
```
The source code looks like lgpl3Plus.
https://sourceforge.net/p/yetanotheraprsc/code/HEAD/tree/trunk/yaac/YAAC/src/main/java/org/ka2ddo/yaac/YAAC.java#l9
