From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] valhalla: 3.1.0 -> 3.4.0
Date: Wed, 16 Aug 2023 08:59:28 +0000
Message-ID: <248414.c1680226930@nixpkgs.nixlore.dev>
In-Reply-To: <248414@nixpkgs.nixlore.dev>
References: <248414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248414#issuecomment-1680226930
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would rather have valhalla visibly broken in hydra than osmscout-server less-visibly broken because it crashes on startup. The problem is that #247563 was merged without proper testing (darwin supports a limited subset of packages, and it was only tested on darwin).

I am working on getting osmscout-server to support valhalla 3.4.0. In the meantime, I would suggest either reverting #247563 until it can be merged without breaking things or just waiting.
