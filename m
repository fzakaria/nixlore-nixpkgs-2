From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mcontrolcenter: init at 0.4.1
Date: Thu, 09 Nov 2023 14:46:04 +0000
Message-ID: <251816.rc1388111376@nixpkgs.nixlore.dev>
In-Reply-To: <251816.patch.cf9c4a734405@nixpkgs.nixlore.dev>
References: <251816@nixpkgs.nixlore.dev> <251816.patch.cf9c4a734405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251816#discussion_r1388111376
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/mcontrolcenter/default.nix b/pkgs/os-specific/linux/mcontrolcenter/default.nix
> @@ -0,0 +1,2 @@
> +{ pkgs ? import <nixpkgs> {} }:
> +pkgs.libsForQt5.callPackage ./derivation.nix {}

Usually, this line would be in `pkgs/top-level/all-packages.nix`.
Also please don't try to import `<nixpkgs>` in nixpkgs.
