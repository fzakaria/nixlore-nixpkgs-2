From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtwebkit: fix build with bison-3.7
Date: Thu, 27 Aug 2020 09:49:08 +0000
Message-ID: <96309.c681845788@nixpkgs.nixlore.dev>
In-Reply-To: <96309@nixpkgs.nixlore.dev>
References: <96309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96309#issuecomment-681845788
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe we can fetch the patch straight from upstream (`https://github.com/qtwebkit/qtwebkit/commit/d92b11fea65364fefa700249bd3340e0cd4c5b31.patch`), but this changes absolutely nothing (the `sha256` sum is the same).

Good idea. Using the upstream URL is cleaner that fetching it from a secondary source.

I also checked that the hash stays the same.
