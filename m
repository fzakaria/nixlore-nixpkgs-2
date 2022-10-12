From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden: 2022.8.1 -> 2022.10.0
Date: Wed, 12 Oct 2022 20:26:00 +0000
Message-ID: <190951.c1276696508@nixpkgs.nixlore.dev>
In-Reply-To: <190951@nixpkgs.nixlore.dev>
References: <190951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190951#issuecomment-1276696508
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right. It didn't copy the desktop item from `desktopItems` but used the file already installed in `$out/share/applications/`. I reverted the `dektopItem` related changed and updated to [version 2022.10.0](https://github.com/bitwarden/clients/releases/tag/desktop-v2022.10.0).
