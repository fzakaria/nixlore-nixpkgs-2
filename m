From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] use unmodified (blob-free) U-Boot for the Rock64 board
Date: Wed, 24 Nov 2021 20:57:53 +0000
Message-ID: <145506.c978214688@nixpkgs.nixlore.dev>
In-Reply-To: <145506@nixpkgs.nixlore.dev>
References: <145506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145506#issuecomment-978214688
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My board is a 4GB v2.0. It was running U-Boot 2020.10 with the proprietary v1.13 768MHz RAM training. I know I have had problems (presumably memory errors) with this setup, but I just ran memtester overnight and it reported no errors. I also tested a few loops of memtester with the upstream memory training (this PR) and had no errors either.
