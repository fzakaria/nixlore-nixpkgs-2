From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Draft: nixos/jellyfin: use upstream jellyfin unit
Date: Sun, 19 Feb 2023 02:05:30 +0000
Message-ID: <149715.c1435816748@nixpkgs.nixlore.dev>
In-Reply-To: <149715@nixpkgs.nixlore.dev>
References: <149715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149715#issuecomment-1435816748
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, update on what I said: It does work, it's just that I had jellyfin running inside a `systemd-nspawn` container and hadn't properly configured the bind mounts and allowed devices for NVENC to work.
