From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [21.05] nss: 3.64 -> 3.68.1; nss_latest: 3.71 -> 3.73; xmlsec: 1.2.31 -> 1.2.32; nss_3_53: mark vulnerable
Date: Thu, 02 Dec 2021 00:39:28 +0000
Message-ID: <148225.r820942705@nixpkgs.nixlore.dev>
In-Reply-To: <148225@nixpkgs.nixlore.dev>
References: <148225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148225#pullrequestreview-820942705
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tried backporting the patch but it doesn't apply cleanly, and even if it did I wouldn't have the confidence to validate that it's correctly fixing the vulnerability in a different codebase at 1am; and it looks like debian didn't backport the patch even to the 3.61 series they're keeping alive.

So all in all I'd say just go and land this, unless someone wants to volunteer to backport the patch and validate the backport correctness

Reviewed-by: Ekleog <Ekleog@users.noreply.github.com>
