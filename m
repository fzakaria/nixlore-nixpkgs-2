From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add a generic Wayland session wrapper script for login managers
Date: Thu, 21 Jan 2021 22:29:26 +0000
Message-ID: <109546.c764982643@nixpkgs.nixlore.dev>
In-Reply-To: <109546@nixpkgs.nixlore.dev>
References: <109546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109546#issuecomment-764982643
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure how much can be shared, but the cage module does this:

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/wayland/cage.nix

It's not completely useful for sway because cage intentionally avoids a login manager (it just automatically logs in as the demo user).
