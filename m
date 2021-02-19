From: "Kazimazi" <Kazimazi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pipewire: 0.3.18 -> 0.3.21
Date: Fri, 19 Feb 2021 19:34:32 +0000
Message-ID: <110615.c782295223@nixpkgs.nixlore.dev>
In-Reply-To: <110615@nixpkgs.nixlore.dev>
References: <110615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110615#issuecomment-782295223
X-GitHub-Login: Kazimazi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I've got my issue resolved... there was a symlink to a non-existent /nix/store/...pipewire3.18 in ~/.config/systemd/user and it was conflicting with the new one. Don't know when or why it got there so I deleted it.
