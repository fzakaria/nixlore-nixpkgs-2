From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ticker: 4.5.4 -> 4.5.5
Date: Sat, 21 Jan 2023 18:08:36 +0000
Message-ID: <211945.c1399302561@nixpkgs.nixlore.dev>
In-Reply-To: <211945@nixpkgs.nixlore.dev>
References: <211945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211945#issuecomment-1399302561
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ive add the backport due to 4.5.4 being completely broken due to the yahoo API requirement changing:

  - https://github.com/achannarasappa/ticker/issues/237
  - Fix: https://github.com/achannarasappa/ticker/commit/e4fca96c4548cca8004ae8de038b786e01c3080b
