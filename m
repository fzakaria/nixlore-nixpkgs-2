From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prosody: add cloud_notify_encrypted module
Date: Fri, 01 Aug 2025 00:20:09 +0000
Message-ID: <213320.rc2246615369@nixpkgs.nixlore.dev>
In-Reply-To: <213320.patch.8403387352a9@nixpkgs.nixlore.dev>
References: <213320@nixpkgs.nixlore.dev> <213320.patch.8403387352a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213320#discussion_r2246615369
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/xmpp/prosody/default.nix b/pkgs/servers/xmpp/prosody/default.nix
> @@ -30,6 +30,7 @@ let
>        luabitop
>        luadbi-sqlite3
>        luaunbound
> +      luaossl

With prosody 13.0.0 on which I am currently working on seems to not require this.

see https://modules.prosody.im/mod_cloud_notify_encrypted

Also there is withExtraLuaPackages

https://gitea.c3d2.de/c3d2/nix-config/src/commit/b71b9121f34e33807a227650f442c054fd88fd90/hosts/jabber/default.nix#L121-L124
