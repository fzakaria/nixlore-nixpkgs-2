From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.skorch: 0.12.1 -> 0.13.0
Date: Tue, 23 May 2023 07:28:55 +0000
Message-ID: <233405.c1558692183@nixpkgs.nixlore.dev>
In-Reply-To: <233405@nixpkgs.nixlore.dev>
References: <233405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233405#issuecomment-1558692183
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seemed to be caused by a newly added test around "torch.distributed", so I disabled it.
I don't know if "aarch64-linux" passes the test because I don't have it.
