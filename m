From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vips: 8.11.2 -> 8.11.3
Date: Sun, 22 Aug 2021 14:23:38 +0000
Message-ID: <135130.c903276966@nixpkgs.nixlore.dev>
In-Reply-To: <135130@nixpkgs.nixlore.dev>
References: <135130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135130#issuecomment-903276966
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I think I'll have a separate PR for vips that removes fetchpatch, and adds a bunch of optional dependencies (e.g. pangocairo), and a fix to nip2. As a version update, this PR stands on its own.

I think this is good to merge
