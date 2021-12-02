From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [21.05] nss: 3.64 -> 3.68.1; nss_latest: 3.71 -> 3.73; xmlsec: 1.2.31 -> 1.2.32; nss_3_53: mark vulnerable
Date: Thu, 02 Dec 2021 01:48:26 +0000
Message-ID: <148225.r820973943@nixpkgs.nixlore.dev>
In-Reply-To: <148225@nixpkgs.nixlore.dev>
References: <148225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148225#pullrequestreview-820973943
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The nix code changes look reasonable enough to me, and both nspr and xmlsec have small enough changelogs in the version changes, so the only thing that I think could be breaking stuff would be the nss update… and for this one we don't have much of a choice, though it seems debian has now backported the patch to 2:3.42.1-1+deb10u4 and 2:3.61-1+deb11u1… but the patch is still not available for 3.53 anyway so we'd need one more backporting step if we wanted to avoid that

Reviewed-by: Ekleog <Ekleog@users.noreply.github.com>
