From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] polymc,prismlauncher: replace PolyMC with PrismLauncher
Date: Wed, 19 Oct 2022 15:32:21 +0000
Message-ID: <196624.r1147830657@nixpkgs.nixlore.dev>
In-Reply-To: <196624@nixpkgs.nixlore.dev>
References: <196624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196624#pullrequestreview-1147830657
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested and working well.

If we're backporting we should probably wait for a tagged release and use that, so we don't get stuck with an arbitrary unstable commit in the backport, that still has mixed branding.

edit: If backporting might be best to not backport deleting the previous package, as I'm not confident that meets the criteria for backporting. It's already tagged as unsafe.

Reviewed-by: LunNova <LunNova@users.noreply.github.com>
