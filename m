From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/boot: add /var/lib/nixos to pathsNeededForBoot
Date: Wed, 29 Sep 2021 17:02:39 +0000
Message-ID: <112823.r766967181@nixpkgs.nixlore.dev>
In-Reply-To: <112823@nixpkgs.nixlore.dev>
References: <112823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112823#pullrequestreview-766967181
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I don't see any reason not to merge this either: it's a standard path which is required for boot, so it makes sense to add it to `pathsNeededForBoot`. It also shouldn't impact people who don't keep `/var/lib/nixos` on its own partition negatively in any way.

Reviewed-by: talyz <talyz@users.noreply.github.com>
