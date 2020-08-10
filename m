From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove obsolete attribute goPackagePath in buildGoModule derivations
Date: Mon, 10 Aug 2020 17:05:17 +0000
Message-ID: <95092.c671475350@nixpkgs.nixlore.dev>
In-Reply-To: <95092@nixpkgs.nixlore.dev>
References: <95092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95092#issuecomment-671475350
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it might be easier to write a simplified `pkgs.buildGoModule2` rather than keep this back-compat.
