From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox-{beta,devedition}-unwrapped: 114.0b7 -> 115.0b7
Date: Tue, 20 Jun 2023 22:08:39 +0000
Message-ID: <238309.c1599638621@nixpkgs.nixlore.dev>
In-Reply-To: <238309@nixpkgs.nixlore.dev>
References: <238309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238309#issuecomment-1599638621
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt I can still reproduce timezone issue with firefox-beta

here is a vm to reproduce the issue ( autologin no password )

`nixos-rebuild build-vm --flake github:kirillrdy/dotfiles/firefox#tsutenkaku`


edit: although that shouldn't block this PR from merging
