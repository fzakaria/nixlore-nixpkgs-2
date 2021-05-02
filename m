From: "beardhatcode" <beardhatcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nextcloud: add option to set datadir and extensions
Date: Sun, 02 May 2021 16:35:48 +0000
Message-ID: <119638.c830835983@nixpkgs.nixlore.dev>
In-Reply-To: <119638@nixpkgs.nixlore.dev>
References: <119638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119638#issuecomment-830835983
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm calling `${occ}/bin/nextcloud-occ upgrade` after the nix based Nextcloud apps are put in place, that should carry out any required migrations.

https://github.com/NixOS/nixpkgs/blob/ad0e917fef78838548430f9a35bd3e2dd8fa03d1/nixos/modules/services/web-apps/nextcloud.nix#L591
