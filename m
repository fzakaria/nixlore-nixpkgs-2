From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unifiStable: 5.14.23 -> 6.0.43
Date: Mon, 28 Dec 2020 15:11:23 +0000
Message-ID: <107797.c751744105@nixpkgs.nixlore.dev>
In-Reply-To: <107797@nixpkgs.nixlore.dev>
References: <107797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107797#issuecomment-751744105
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you put the `unifiStable = unifi6` in pkgs/top-level/aliases.nix instead? This will make sure it's not used in nixpkgs itself anymore.
