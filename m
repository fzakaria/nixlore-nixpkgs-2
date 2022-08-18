From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot: 3.4.4 -> 3.5
Date: Thu, 18 Aug 2022 05:18:43 +0000
Message-ID: <186692.c1219048090@nixpkgs.nixlore.dev>
In-Reply-To: <186692@nixpkgs.nixlore.dev>
References: <186692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186692#issuecomment-1219048090
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the patch has changed the way it handles alsa

The only change is the line number of where the alsa lib is injected, check the same file in master https://github.com/NixOS/nixpkgs/blob/da87f771027c5fe2db7d93d4e56197849236dc5a/pkgs/development/tools/godot/pkg_config_additions.patch#L21
