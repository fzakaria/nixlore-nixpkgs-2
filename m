From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnupg: 2.2.27 -> 2.3.3
Date: Sat, 13 Nov 2021 23:18:40 +0000
Message-ID: <145434.c968173633@nixpkgs.nixlore.dev>
In-Reply-To: <145434@nixpkgs.nixlore.dev>
References: <145434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145434#issuecomment-968173633
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right. AFAICT not much attention has been paid to gnupg in nixpkgs in recent years. Sticking with an LTS release generally reduces maintenance overhead, e.g. potentially makes it easier to update/apply a security fix, when everybody forgot about gnupg again for a year.

While "latest and greatest" is fine, personally I'd much rather stay with a tried and true version, when it comes to something as critical as gnupg. We probably don't have any official policies on anything like that, though.
