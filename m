From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-go: fix executable name
Date: Sun, 24 May 2020 13:38:55 +0000
Message-ID: <88610.c633232360@nixpkgs.nixlore.dev>
In-Reply-To: <88610@nixpkgs.nixlore.dev>
References: <88610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88610#issuecomment-633232360
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I kind of doubt anybody uses wireguard-go on Nix.

There are people who use Nix and wireguard on operating systems other than Linux (e.g. macOS). 
I originally added the package to use it in a wireguard module for `nix-darwin`, but soon after that a native macOS app for Wireguard was released, and it works well enough for the `nix-darwin` module to stay low on my todo list.
