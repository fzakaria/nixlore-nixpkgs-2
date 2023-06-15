From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lemmy: make update.sh more robust
Date: Thu, 15 Jun 2023 17:39:39 +0000
Message-ID: <237909.c1593484612@nixpkgs.nixlore.dev>
In-Reply-To: <237909@nixpkgs.nixlore.dev>
References: <237909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237909#issuecomment-1593484612
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada it works perfectly, lets get it merged!
previously I misunderstood `$directory` variable, so there is no need to use `nix-build ... --dry-run`
