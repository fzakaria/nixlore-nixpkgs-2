From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dwm: cleanup
Date: Mon, 08 Feb 2021 16:38:46 +0000
Message-ID: <112299.rc572193004@nixpkgs.nixlore.dev>
In-Reply-To: <112299.rc572178593@nixpkgs.nixlore.dev>
References: <112299@nixpkgs.nixlore.dev> <112299.rc572178593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112299#discussion_r572193004
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21670,11 +21670,6 @@ in
>      patches = config.dwm.patches or [];

How many packages still use the config interface? I think it is 'reserved' for NixOS or external programs like Home Manager.

User-provided patches are usually a parameter with null as default.
