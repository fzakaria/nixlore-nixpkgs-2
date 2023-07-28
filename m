From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hnswlib: init at 0.7.0
Date: Fri, 28 Jul 2023 09:04:16 +0000
Message-ID: <245828.c1655327356@nixpkgs.nixlore.dev>
In-Reply-To: <245828@nixpkgs.nixlore.dev>
References: <245828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245828#issuecomment-1655327356
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I moved the test data generation from `preConfigure` to `preCheck` and reduced one conditional branch.
