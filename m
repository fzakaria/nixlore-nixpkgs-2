From: "forgondolin" <forgondolin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubo-migrator: add migration from 12 to 13
Date: Thu, 02 Feb 2023 17:14:45 +0000
Message-ID: <209304.rc1094830994@nixpkgs.nixlore.dev>
In-Reply-To: <209304.rc1086548630@nixpkgs.nixlore.dev>
References: <209304@nixpkgs.nixlore.dev> <209304.rc1086548630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209304#discussion_r1094830994
X-GitHub-Login: forgondolin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/kubo-migrator/all-migrations.nix b/pkgs/applications/networking/kubo-migrator/all-migrations.nix
> @@ -23,8 +23,9 @@ let
>    };

Don't want to stop the idea here, but if I remember, the biggest problem in the migrator was that [qlts](https://github.com/ipfs/fs-repo-migrations/issues/157)
Wouldn't be easier try to upgrade this specific package to 1.18? Just for curiosity.
