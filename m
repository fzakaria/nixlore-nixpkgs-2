From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [Backport release-23.05] Update all firefox packages to {117.0.1, 115.2.1esr, 118.0b7}
Date: Wed, 13 Sep 2023 13:41:18 +0000
Message-ID: <254804.c1717660081@nixpkgs.nixlore.dev>
In-Reply-To: <254804@nixpkgs.nixlore.dev>
References: <254804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254804#issuecomment-1717660081
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to have broken the thunderbird build, because on release-23.05, nss_esr is 3.79.4 instead of 3.90.

So we should either revert f81059c16b16d9826ef7fd0ecc23bf3d0888f859 or backport nss_esr updates (through staging-23.05).
