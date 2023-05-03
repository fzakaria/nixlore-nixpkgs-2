From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/47] haskellPackages: update stackage and hackage
Date: Wed, 03 May 2023 13:05:18 +0000
Message-ID: <228965.c1532998703@nixpkgs.nixlore.dev>
In-Reply-To: <228965@nixpkgs.nixlore.dev>
References: <228965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228965#issuecomment-1532998703
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you want, we can exempt utility-ht from being hold back by stackage.

No need, Stackage only forbids breaking updates according to PVP. There is actually no way that 0.0.17 is considered breaking, so Stackage *will* update to it. This is merely a case of unfortunate timing where our bump is after the release, but before the Stackage CI having a chance to verify that the version update is okay. We can probably preempt the bump and sort it out when Stackage catches up.
