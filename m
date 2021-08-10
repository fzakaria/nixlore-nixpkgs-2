From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Latest stable and unstable sees sporadic reboots with watchdog enabled
Date: Tue, 10 Aug 2021 00:54:22 +0000
Message-ID: <131920.c895648402@nixpkgs.nixlore.dev>
In-Reply-To: <131920@nixpkgs.nixlore.dev>
References: <131920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131920#issuecomment-895648402
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The offending patch was reverted in linux-stable: https://lore.kernel.org/linux-watchdog/YQzWl9GeD6OgxzWA@kroah.com/. If this is the cause, it should be fixed by #133200 (but 5.12 is EOL and won't get the fix).
