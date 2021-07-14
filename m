From: "noughtmare" <noughtmare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tribler needs update from 7.4.4 to 7.5.1
Date: Wed, 14 Jul 2021 14:07:24 +0000
Message-ID: <93053.c879923904@nixpkgs.nixlore.dev>
In-Reply-To: <93053@nixpkgs.nixlore.dev>
References: <93053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93053#issuecomment-879923904
X-GitHub-Login: noughtmare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm able to run Tribler 7.10.0 with these derivations: [tribler.tar.gz](https://github.com/NixOS/nixpkgs/files/6816648/tribler.tar.gz). Extract that somewhere and then run `nix-env -i -f tribler.nix` to install. I am a nix noob and have done absolutely no testing other than running it for some time, but everything seems to work. The only problem that I have is that the file chooser (when you click Add torrent -> Import torrent from file) doesn't use my system theme.
