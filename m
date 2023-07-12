From: "dotemup" <dotemup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaac: init at 1.0-beta182
Date: Wed, 12 Jul 2023 23:36:02 +0000
Message-ID: <242764.rc1261820835@nixpkgs.nixlore.dev>
In-Reply-To: <242764.rc1259154690@nixpkgs.nixlore.dev>
References: <242764@nixpkgs.nixlore.dev> <242764.rc1259154690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242764#discussion_r1261820835
X-GitHub-Login: dotemup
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

Updated in latest.
