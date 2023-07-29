From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onionshare-gui: add .desktop, icon and appdata
Date: Sat, 29 Jul 2023 16:35:07 +0000
Message-ID: <245914.rc1278338267@nixpkgs.nixlore.dev>
In-Reply-To: <245914.patch.6b7144b52163@nixpkgs.nixlore.dev>
References: <245914@nixpkgs.nixlore.dev> <245914.patch.6b7144b52163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245914#discussion_r1278338267
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/onionshare/default.nix b/pkgs/applications/networking/onionshare/default.nix
> @@ -138,6 +138,15 @@ rec {
>  
>      nativeBuildInputs = [ qt5.wrapQtAppsHook ];
>  
> +    postInstall = ''
> +      mkdir -p $out/share/applications
> +      mkdir $out/share/icons
> +      mkdir $out/share/appdata

```suggestion
      mkdir -p $out/share/{appdata,applications,icons}
```
