From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: use sudo when whoami != root
Date: Fri, 17 Feb 2023 13:43:51 +0000
Message-ID: <216710.c1434669232@nixpkgs.nixlore.dev>
In-Reply-To: <216710@nixpkgs.nixlore.dev>
References: <216710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216710#issuecomment-1434669232
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not use --use-remote-sudo as a fallback? I am using that with an increased sudo timeout and think it should be better than running nix as root.

Also does this overwrite --use-remote-sudo?

Can this write flake.lock files with sudo?
