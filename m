From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packages-config: drop versioned emacsPackages alias
Date: Sat, 15 Oct 2022 21:25:11 +0000
Message-ID: <151829.r1143229053@nixpkgs.nixlore.dev>
In-Reply-To: <151829@nixpkgs.nixlore.dev>
References: <151829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151829#pullrequestreview-1143229053
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Why is `emacsPackages` treated differently from the other `*Packages`? IMO it doesn't hurt to add it to the `inherit (super)` list just in case it's ever made `dontRecurseIntoAttrs`.

Reviewed-by: ncfavier <ncfavier@users.noreply.github.com>
