From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.urllib3: remove pyopenssl as it is no longer recommended
Date: Mon, 04 Jul 2022 16:08:21 +0000
Message-ID: <179159.c1173972140@nixpkgs.nixlore.dev>
In-Reply-To: <179159@nixpkgs.nixlore.dev>
References: <179159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179159#issuecomment-1173972140
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I meant to implement the darwin handling into master and then make a PR against staging where the optional darwin handling is replaced with the unconditional one/removal.

Now it's too late to do this without a merge conflict of course; I just would prefer to do it this way next time to reduce breakage time.

Workaround to master first, rebuild-heavy change that does it properly to staging.

> pyopenssl is marked broken for aarch64-darwin since 11. May which is almost 6 weeks ago.

Only in staging. It's only been broken on master (where everyone would notice) since the last staging-next.
