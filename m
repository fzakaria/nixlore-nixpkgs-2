From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: fix CVE-2023-1972
Date: Fri, 26 May 2023 09:20:05 +0000
Message-ID: <234152.c1564084843@nixpkgs.nixlore.dev>
In-Reply-To: <234152@nixpkgs.nixlore.dev>
References: <234152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234152#issuecomment-1564084843
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd like to make sure ofborg tests pass before setting this ready for review.

Aha, makes sense. A word of caution: given that it's a stdenv package the chance is high that tests will timeout.
