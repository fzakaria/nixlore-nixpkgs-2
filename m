From: "cidkidnix" <cidkidnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Gnome: Add appstream refresh so new apps are picked up
Date: Mon, 12 Jul 2021 02:39:55 +0000
Message-ID: <129907.c877926581@nixpkgs.nixlore.dev>
In-Reply-To: <129907@nixpkgs.nixlore.dev>
References: <129907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129907#issuecomment-877926581
X-GitHub-Login: cidkidnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only issue is nix-env installing packages won't be picked up (unless it's possible to add a hook to the end of nix-env installs)

EDIT: Another issue is some gnome apps (eg tested with gnome-builder) don't actually get refreshed from this
