From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update alsa packages
Date: Wed, 05 Jan 2022 16:55:27 +0000
Message-ID: <151357.rc778981268@nixpkgs.nixlore.dev>
In-Reply-To: <151357.patch.d7cb7ec41650@nixpkgs.nixlore.dev>
References: <151357@nixpkgs.nixlore.dev> <151357.patch.d7cb7ec41650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151357#discussion_r778981268
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/alsa-project/alsa-plugins/default.nix b/pkgs/os-specific/linux/alsa-project/alsa-plugins/default.nix
> @@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
>      description = "Various plugins for ALSA";
>      homepage = "http://alsa-project.org/";
>      license = licenses.lgpl21;
> -    maintainers = [ maintainers.marcweber ];
> +    maintainers = [ maintainers.marcweber maintainers.l-as ];

```suggestion
    maintainers = with maintainers; [ marcweber l-as ];
```
