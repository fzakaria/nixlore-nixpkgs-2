From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.09] telegram-desktop crashes on startup on wayland (GNOME)
Date: Tue, 22 Dec 2020 14:24:18 +0000
Message-ID: <107367.c749564519@nixpkgs.nixlore.dev>
In-Reply-To: <107367@nixpkgs.nixlore.dev>
References: <107367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107367#issuecomment-749564519
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, this used to work on 20.09 - something was updated and introduced this regression.

Yes, I only meant that this is likely an upstream issue and not a Nixpkgs specific packaging issue.
I also missed that this is on NixOS 20.09.

> Actually there is, you could backport the Telegram update from nixpkgs-unstable which fixes this problem.

No idea which update fixes the problem though - the issue doesn't seem to provide that information - and I have no Telegram-Desktop test setup for NixOS 20.09. Feel free to submit a PR, we could e.g. backport 2.4.4 for #102904 anyway (we only lack a tester/maintainer for 20.09). I can also create the PR if you want but someone would need to test it.
