From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3Packages.pyobjc: Reinit
Date: Fri, 04 Dec 2020 09:40:17 +0000
Message-ID: <102306.rc535965343@nixpkgs.nixlore.dev>
In-Reply-To: <102306.rc535819622@nixpkgs.nixlore.dev>
References: <102306@nixpkgs.nixlore.dev> <102306.rc535819622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102306#discussion_r535965343
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk/default.nix b/pkgs/os-specific/darwin/apple-sdk/default.nix
> @@ -106,6 +106,8 @@ let
>            cp -R "${sdk.out}/Library/Frameworks/$name.framework/Versions/$current/Headers" .
>          fi
>  
> +        ln -s -L "/System/Library/Frameworks/$nested_path/Versions/$current/$name"

After fixing the wrong stat this is no longer necessary.
