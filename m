From: "paulsmith" <paulsmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextDNS activate
Date: Sat, 06 Jan 2024 22:59:13 +0000
Message-ID: <225634.c1879868015@nixpkgs.nixlore.dev>
In-Reply-To: <225634@nixpkgs.nixlore.dev>
References: <225634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225634#issuecomment-1879868015
X-GitHub-Login: paulsmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd also be interested in making this a better experience. On macOS, [nix-darwin has it defined as a service](https://github.com/LnL7/nix-darwin/blob/master/modules/services/nextdns/default.nix), but it simply installs the nextdns binary and creates a launchctl config, but doesn't run the nextdns install step or activate the service.
