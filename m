From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dwm: cleanup
Date: Mon, 08 Feb 2021 16:42:00 +0000
Message-ID: <112299.rc572195420@nixpkgs.nixlore.dev>
In-Reply-To: <112299.rc572178593@nixpkgs.nixlore.dev>
References: <112299@nixpkgs.nixlore.dev> <112299.rc572178593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112299#discussion_r572195420
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21670,11 +21670,6 @@ in
>      patches = config.dwm.patches or [];

:shrug: I have no idea

I just saw `conf` was on the `dwm-git` copy but not on `dwm` but they both include it on the first line.
