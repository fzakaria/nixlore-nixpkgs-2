From: "ShrykeWindgrace" <ShrykeWindgrace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powershell: 7.1.0 -> 7.1.3
Date: Fri, 12 Mar 2021 16:51:23 +0000
Message-ID: <116068.rc593316768@nixpkgs.nixlore.dev>
In-Reply-To: <116068.rc593295089@nixpkgs.nixlore.dev>
References: <116068@nixpkgs.nixlore.dev> <116068.rc593295089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116068#discussion_r593316768
X-GitHub-Login: ShrykeWindgrace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/powershell/default.nix b/pkgs/shells/powershell/default.nix
> @@ -4,8 +4,8 @@
>  let platformString = if stdenv.isDarwin then "osx"
>                       else if stdenv.isLinux then "linux"
>                       else throw "unsupported platform";
> -    platformSha = if stdenv.isDarwin then "0zv02h3njphrs8kgmicy7w40mmhmigdfl38f2dpwrs6z67f8vrm2"
> -                     else if stdenv.isLinux then "0dka2q8ijg3ryzwmxapf8aq55d0sgaj6jj0rzj2738in9g4w2hbh"
> +    platformSha = if stdenv.isDarwin then "0w44ws8b6zfixf7xz93hmplqsx18279n9x8j77y4rbzs13fldvsn"

@SuperSandro2000  Of that I have no doubt. I can take a look at that, but I can not promise anything tangible soon =)
