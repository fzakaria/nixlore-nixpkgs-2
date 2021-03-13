From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql80: downgrade icu to icu67
Date: Sat, 13 Mar 2021 01:13:05 +0000
Message-ID: <116123.c797839645@nixpkgs.nixlore.dev>
In-Reply-To: <116123@nixpkgs.nixlore.dev>
References: <116123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116123#issuecomment-797839645
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> At a more meta-level, how did the break land with _ofborg_ building everything?

icu probably got updated on staging and the minimal tests passed. It is unstable after all and such things can happen.

A few packages got a downgrade when there is no easy patch available upstream. The next update should check if we can remove this again.
