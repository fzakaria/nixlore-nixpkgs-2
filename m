From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-bin: disable automatic updates
Date: Tue, 08 Mar 2022 14:16:16 +0000
Message-ID: <163025.r903073621@nixpkgs.nixlore.dev>
In-Reply-To: <163025@nixpkgs.nixlore.dev>
References: <163025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163025#pullrequestreview-903073621
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Yeah it looks to me like `lib.optionalAttrs usesNixExtensions` on the general policy that just held `DisableAppUpdate = true;` was a step too far. Otherwise there's no reason to have the 2 separate attr-sets with the same condition merge

---

I'm happy with this change but happy to wait for a reply

Reviewed-by: 06kellyjac <06kellyjac@users.noreply.github.com>
