From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dirstalk: init at 1.3.3
Date: Wed, 28 Sep 2022 22:27:01 +0000
Message-ID: <193308.c1261526112@nixpkgs.nixlore.dev>
In-Reply-To: <193308@nixpkgs.nixlore.dev>
References: <193308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193308#issuecomment-1261526112
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it's also [broken](https://logs.nix.ci/?key=nixos/nixpkgs.193308&attempt_id=b6c0a097-d933-4b53-88d8-e51d20c1f701) on Darwin. Maybe it would be possible to make it work by playing around with `CGO_ENABLED` and static/dynamic linking.
