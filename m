From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] teamviewer: fix #96633, #44307 and #97148 + 15.15.5 -> 15.18.5 -> 15.22.3
Date: Tue, 12 Oct 2021 18:11:17 +0000
Message-ID: <140076.rc727380125@nixpkgs.nixlore.dev>
In-Reply-To: <140076.rc727359062@nixpkgs.nixlore.dev>
References: <140076@nixpkgs.nixlore.dev> <140076.rc727359062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140076#discussion_r727380125
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/teamviewer/default.nix b/pkgs/applications/networking/remote/teamviewer/default.nix
> @@ -51,24 +73,30 @@ mkDerivation rec {
> [...]
>    '';
>  
>    dontStrip = true;
> +  dontWrapQtApps = true;
>    preferLocalBuild = true;
>  
>    meta = with lib; {
>      homepage = "http://www.teamviewer.com";

Done in e81107e2757bf5c075707f808c3c1f94c8be7c86.
