From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minimal-bootstrap: use recursive FOD to make nix unpack bootstrap sources
Date: Tue, 18 Jul 2023 17:43:23 +0000
Message-ID: <241001.c1640680090@nixpkgs.nixlore.dev>
In-Reply-To: <241001@nixpkgs.nixlore.dev>
References: <241001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241001#issuecomment-1640680090
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure we fully understand the implications of this change. It's effectively changing the position of cache.nixos.org from being a cache to being a source for bootstrapping nixpkgs.

The advantage is pretty obvious, but I think there is a downside where bootstrapping becomes harder if cache.nixos.org were to disappear or lost those files.
