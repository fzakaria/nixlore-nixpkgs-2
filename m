From: "scintill" <scintill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meld displays nothing in right pane when comparing directories
Date: Fri, 12 Jul 2024 02:12:22 +0000
Message-ID: <106844.c2224298826@nixpkgs.nixlore.dev>
In-Reply-To: <106844@nixpkgs.nixlore.dev>
References: <106844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106844#issuecomment-2224298826
X-GitHub-Login: scintill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to add another data point: I put meld in my NixOS `environment.systemPackages`. I had right-hand side of `git difftool -d --symlinks` displaying wrong, and similar error messages as listed above about `emblem-symbolic-link`, until I added `gnome.adwaita-icon-theme` in systemPackages.

nixpkgs commit 9b5328b7f761a7bbdc0e332ac4cf076a3eedb89b.
