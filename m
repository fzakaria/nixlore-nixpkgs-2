From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wolfssl: 5.5.4 -> 5.6.3
Date: Tue, 01 Aug 2023 20:38:42 +0000
Message-ID: <239027.c1661058496@nixpkgs.nixlore.dev>
In-Reply-To: <239027@nixpkgs.nixlore.dev>
References: <239027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239027#issuecomment-1661058496
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `uclient` will need to have darwin removed from its platforms because the new bump adds use of `strdupa` which macos doesn't have.
