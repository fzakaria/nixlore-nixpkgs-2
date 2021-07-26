From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Plasma Mobile Gear: 21.05 -> 21.06 -> 21.07 -> 21.08
Date: Mon, 26 Jul 2021 07:57:42 +0000
Message-ID: <130151.rc676376448@nixpkgs.nixlore.dev>
In-Reply-To: <130151@nixpkgs.nixlore.dev>
References: <130151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130151#discussion_r676376448
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/plasma-mobile/koko.nix b/pkgs/applications/plasma-mobile/koko.nix
> @@ -0,0 +1,81 @@
> [...]
> +    ln -s ${cities1000} src/cities1000.zip
> +  '';
> +
> +  meta = with lib; {
> +    description = "Image gallery mobile application";
> +    homepage = "https://apps.kde.org/koko/";
> +    # LGPL-2.1-only OR LGPL-3.0-only OR LicenseRef-KDE-Accepted-LGPL
> +    license = [ licenses.lgpl3Only licenses.lgpl21Only ];

```suggestion
    license = with licenses; [ lgpl3Only lgpl21Only ];
```
