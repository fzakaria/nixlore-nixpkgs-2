From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/display-managers: add option to disable starting graphical-session
Date: Sat, 25 Mar 2023 08:44:03 +0000
Message-ID: <218716.c1483766034@nixpkgs.nixlore.dev>
In-Reply-To: <218716@nixpkgs.nixlore.dev>
References: <218716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218716#issuecomment-1483766034
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a drive-by comment since I'm currently trying to untangle this myself, but this would make having both Wayland *and* Xorg sessions more difficult.

I feel like the whole xinit stack in NixOS may need a review from ground up to make it support Wayland sessions, rather than little patches for specific issues like this one, with a clear flow for which scripts are expected to be run at what time for each compositor.
