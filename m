From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] prefetch-npm-deps: use isahc instead of ureq
Date: Thu, 29 Jun 2023 12:52:28 +0000
Message-ID: <240419.c1613131091@nixpkgs.nixlore.dev>
In-Reply-To: <240419@nixpkgs.nixlore.dev>
References: <240419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240419#issuecomment-1613131091
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just run the `passthru.tests`. And I think it's caused by the unstable network, not really TLS problem.

Hmm, maybe openssl isn't that resilient then. I'll add some basic retry logic back then, thank you!
