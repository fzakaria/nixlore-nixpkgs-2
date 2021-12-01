From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nss: 3.72 -> 3.73, fix CVE-2021-43527
Date: Wed, 01 Dec 2021 23:56:58 +0000
Message-ID: <148219.c984164884@nixpkgs.nixlore.dev>
In-Reply-To: <148219@nixpkgs.nixlore.dev>
References: <148219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148219#issuecomment-984164884
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nss` has enough reverse dependencies to justify merging it into staging. But at the same time, this sounds quite critical, so it might be worth merging it into master?

Pinging @NixOS/security here as this sounds serious to me. I don't understand enough on how nss is integrated, forgive me if it turns out to be not worth the fuzz.

Edit: Also linking the original MFSA-2021-51: https://www.mozilla.org/en-US/security/advisories/mfsa2021-51/
