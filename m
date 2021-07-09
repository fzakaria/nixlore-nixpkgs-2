From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] plasma5: 5.21.5 -> 5.22
Date: Fri, 09 Jul 2021 19:28:39 +0000
Message-ID: <127389.c877409580@nixpkgs.nixlore.dev>
In-Reply-To: <127389@nixpkgs.nixlore.dev>
References: <127389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127389#issuecomment-877409580
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Konsole is not installed using `nix-env`, no. And the other issue affects, it seems, every part of systemd with file access, including Dolphin, the start menu, and the desktop itself (for displaying desktop icons, presumably), none of which are installed using `nix-env`.
