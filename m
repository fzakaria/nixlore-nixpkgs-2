From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.jupyter: uid/gid are not fixed
Date: Mon, 29 Aug 2022 16:42:59 +0000
Message-ID: <175674.c1230561600@nixpkgs.nixlore.dev>
In-Reply-To: <175674@nixpkgs.nixlore.dev>
References: <175674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175674#issuecomment-1230561600
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've hacked up the nixpkgs module to support only DynamicUser: https://github.com/sersorrel/config/blob/57c176aa682d98e76ae040018457abd34b99dd4c/hosts/the/jupyter/jupyter.nix

I have no idea how to upstream that in a backwards-compatible way, though.
