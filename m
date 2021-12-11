From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "zfs: unlock for 5.15"
Date: Sat, 11 Dec 2021 16:26:05 +0000
Message-ID: <146310.c991701977@nixpkgs.nixlore.dev>
In-Reply-To: <146310@nixpkgs.nixlore.dev>
References: <146310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146310#issuecomment-991701977
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You win some, you lose some I guess.

This in combination with #147446 means that I woke up the other day to not getting a graphical login screen. Turns out that thanks to 5.14 being EOL I'm now stuck on 5.10, where amdgpu does not yet have any support for my card at all (RDNA2).
