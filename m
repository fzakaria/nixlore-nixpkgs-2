From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/unifi + nixos/gpsd: fix after #133166
Date: Thu, 16 Sep 2021 23:02:01 +0000
Message-ID: <138027.rc710555406@nixpkgs.nixlore.dev>
In-Reply-To: <138027.rc710248867@nixpkgs.nixlore.dev>
References: <138027@nixpkgs.nixlore.dev> <138027.rc710248867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138027#discussion_r710555406
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unifi.nix b/nixos/modules/services/networking/unifi.nix
> @@ -116,9 +116,13 @@ in
>  
>      users.users.unifi = {
>        uid = config.ids.uids.unifi;

This fixes the eval when using these modules, which got broken in #133166

Feel free to open a PR with a different fix for these modules @symphorien, but I'd just like for things to evaluate again, tbh.
