From: "j4james" <j4james@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xfce4-terminal: no sixel support
Date: Sat, 29 Nov 2025 23:24:13 +0000
Message-ID: <252845.c3592019832@nixpkgs.nixlore.dev>
In-Reply-To: <252845@nixpkgs.nixlore.dev>
References: <252845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252845#issuecomment-3592019832
X-GitHub-Login: j4james
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, Sixel broke when they switched to GTK 4. See https://gitlab.gnome.org/GNOME/vte/-/issues/2717

So if you want a build of vte with working Sixel, I think you need a fork from some point earlier than https://github.com/GNOME/vte/commit/c557b2300c835f0d22b6647c9155efdf101d0c2e.
