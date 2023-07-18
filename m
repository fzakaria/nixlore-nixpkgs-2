From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xorg.xkeyboardconfig_custom: update for 2.39
Date: Tue, 18 Jul 2023 19:20:33 +0000
Message-ID: <244174.rc1267210342@nixpkgs.nixlore.dev>
In-Reply-To: <244174.rc1267143142@nixpkgs.nixlore.dev>
References: <244174@nixpkgs.nixlore.dev> <244174.rc1267143142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244174#discussion_r1267210342
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
> @@ -579,28 +579,6 @@ self: super:
> [...]
> -        .
> -        w
> -        EOF
> -        done
> -
>          # add model description
>          ${ed}/bin/ed -v rules/base.xml <<EOF
>          /<\/modelList>

I did a few years ago, IIRC without this the layout is not selectable from a DE, possibly not even from setxkbmap.
