From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/security/wrappers: fix for #98863
Date: Wed, 16 Nov 2022 19:23:22 +0000
Message-ID: <201536.rc1024420242@nixpkgs.nixlore.dev>
In-Reply-To: <201536.rc1024413278@nixpkgs.nixlore.dev>
References: <201536@nixpkgs.nixlore.dev> <201536.rc1024413278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201536#discussion_r1024420242
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/default.nix b/nixos/modules/security/wrappers/default.nix
> @@ -92,7 +90,7 @@ let
>      }:
>      ''
>        cp ${securityWrapper}/bin/security-wrapper "$wrapperDir/${program}"

I think this was renamed from setuid wrapper to security wrapper, because there is setuid, setgid, setcap, and who knows what gets added later…

But maybe `nixos-security-wrapper` ?
