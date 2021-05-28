From: "neonfuz" <neonfuz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dwm: cleanup
Date: Fri, 28 May 2021 15:48:02 +0000
Message-ID: <112299.rc641650214@nixpkgs.nixlore.dev>
In-Reply-To: <112299.rc572178593@nixpkgs.nixlore.dev>
References: <112299@nixpkgs.nixlore.dev> <112299.rc572178593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112299#discussion_r641650214
X-GitHub-Login: neonfuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21670,11 +21670,6 @@ in
>      patches = config.dwm.patches or [];

I don't understand why the config reference was removed, I use nixpkgs.config.dwm.patches to set my patches and this needlessly broke my config on 21.05 upgrade. I'm making an issue to add this feature back.
