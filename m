From: "algorithmiker" <algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: use sudo when whoami != root
Date: Fri, 17 Feb 2023 06:46:59 +0000
Message-ID: <216710.c1434171059@nixpkgs.nixlore.dev>
In-Reply-To: <216710@nixpkgs.nixlore.dev>
References: <216710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216710#issuecomment-1434171059
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there should be a way to disable this functionality.

I know this is not advised, but one might get a surprise if 
a) they are not root
b) they're not running with sudo

but 
c) they have rights to write /nix/store.


maybe a `--force-disable-auto-sudo` flag?
