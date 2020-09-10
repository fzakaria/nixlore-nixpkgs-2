From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chrony: Create state directory with correct owner.
Date: Thu, 10 Sep 2020 03:05:49 +0000
Message-ID: <97592.c689947706@nixpkgs.nixlore.dev>
In-Reply-To: <97592@nixpkgs.nixlore.dev>
References: <97592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97592#issuecomment-689947706
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. That all makes sense then. I propose the following:

1. Merge this as the fix for now. If you approve I will merge.
2. Contact the chrony devs to update to not check for root.
3. If they are unresponsive we can consider patching crhony, however I would prefer to stick to upstream as possible.
