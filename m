From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/activation-script: Fix dependencies for dry activation
Date: Sun, 12 Sep 2021 12:49:42 +0000
Message-ID: <137508.r752155819@nixpkgs.nixlore.dev>
In-Reply-To: <137508@nixpkgs.nixlore.dev>
References: <137508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137508#pullrequestreview-752155819
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think this is a good solution, @dasJ! The only possible issue I see is if some dry activation script has a dependency that doesn't support dry activation, but the dry-activation script depends critically on the dependency running, which seems unlikely to me.

Reviewed-by: ryantm <ryantm@users.noreply.github.com>
