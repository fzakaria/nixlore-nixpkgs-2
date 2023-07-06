From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] groff: 1.22.4 -> 1.23.0
Date: Thu, 06 Jul 2023 21:37:56 +0000
Message-ID: <241870.c1624341054@nixpkgs.nixlore.dev>
In-Reply-To: <241870@nixpkgs.nixlore.dev>
References: <241870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241870#issuecomment-1624341054
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on clean `staging` at 87956dffc783d305522cb1819913aeb5697329fe:

- without this PR `man-db` builds fine
- with this PR it fails the same tests as in https://github.com/NixOS/nixpkgs/pull/241870#issuecomment-1624244815
