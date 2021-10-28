From: "dukc" <dukc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Audio seems to be disabled by default in Tor Browser
Date: Thu, 28 Oct 2021 17:40:44 +0000
Message-ID: <93316.c954060835@nixpkgs.nixlore.dev>
In-Reply-To: <93316@nixpkgs.nixlore.dev>
References: <93316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93316#issuecomment-954060835
X-GitHub-Login: dukc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two possibilities that come to mind:

1: You didn't install by attribute. you need to do `nix-env -iA nixos.tor-browser-pulse` (assuming your nix channel name is `nixos`) as opposed to `nix-env -i tor-browser-pulse`

2: Your `config.nix` is indeed in the wrong place or wrongly named. I don't recall straight how it should be named. Believe the nixpkgs manual with this one, not me.
