From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python27: switch to ActiveState's fork for Python 2
Date: Mon, 28 Nov 2022 11:33:59 +0000
Message-ID: <203428.c1328928665@nixpkgs.nixlore.dev>
In-Reply-To: <203428@nixpkgs.nixlore.dev>
References: <203428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203428#issuecomment-1328928665
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In `master` branch of ActiveState there is one other CVE that will be included in the 2.7.18.6 release: https://github.com/ActiveState/cpython/commit/eeb7fe50450f08a782921f3229abed2f23e7b2d7

However, this CVE-2021-3733 is a DoS bug so it shouldn't be that problematic. And it should be fixed soon anyway (once ActiveState tags a new release).
