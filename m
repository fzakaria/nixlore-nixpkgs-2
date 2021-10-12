From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] teamviewer: fix #96633, #44307 and #97148 + 15.15.5 -> 15.18.5 -> 15.22.3
Date: Tue, 12 Oct 2021 17:39:06 +0000
Message-ID: <140076.rc727358115@nixpkgs.nixlore.dev>
In-Reply-To: <140076.patch.975ab7f3a02a@nixpkgs.nixlore.dev>
References: <140076@nixpkgs.nixlore.dev> <140076.patch.975ab7f3a02a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140076#discussion_r727358115
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/teamviewer/default.nix b/pkgs/applications/networking/remote/teamviewer/default.nix
> @@ -38,6 +39,27 @@ mkDerivation rec {
>      ln -s /var/log/teamviewer $out/share/teamviewer/logfiles
>      ln -s ${xdg-utils}/bin $out/share/teamviewer/tv_bin/xdg-utils
>  
> +    declare in_script_dir="./opt/teamviewer/tv_bin/script"

```suggestion
    in_script_dir="./opt/teamviewer/tv_bin/script"
```
