From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prosody: add cloud_notify_encrypted module
Date: Fri, 01 Aug 2025 04:38:33 +0000
Message-ID: <213320.rc2246878502@nixpkgs.nixlore.dev>
In-Reply-To: <213320.rc2246615369@nixpkgs.nixlore.dev>
References: <213320@nixpkgs.nixlore.dev> <213320.rc2246615369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213320#discussion_r2246878502
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/xmpp/prosody/default.nix b/pkgs/servers/xmpp/prosody/default.nix
> @@ -30,6 +30,7 @@ let
>        luabitop
>        luadbi-sqlite3
>        luaunbound
> +      luaossl

Oh, they updated this.. I'll try to remove luaossl in my build and update over the weekend
