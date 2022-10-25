From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitea + nixos/gitea: unpin & set proper SystemCallFilter
Date: Tue, 25 Oct 2022 06:30:58 +0000
Message-ID: <197472.rc1004056249@nixpkgs.nixlore.dev>
In-Reply-To: <197472.patch.c1e1336f50e4@nixpkgs.nixlore.dev>
References: <197472@nixpkgs.nixlore.dev> <197472.patch.c1e1336f50e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197472#discussion_r1004056249
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -592,7 +592,7 @@ in
>          PrivateMounts = true;
>          # System Call Filtering
>          SystemCallArchitectures = "native";
> -        SystemCallFilter = "~@clock @cpu-emulation @debug @keyring @memlock @module @mount @obsolete @raw-io @reboot @resources @setuid @swap";

See https://github.com/NixOS/nixpkgs/pull/197657#discussion_r1004054681 .

Does that comment apply here too?
