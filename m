From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.wandb: disable even more tests
Date: Fri, 26 May 2023 08:49:21 +0000
Message-ID: <234059.c1564035316@nixpkgs.nixlore.dev>
In-Reply-To: <234059@nixpkgs.nixlore.dev>
References: <234059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234059#issuecomment-1564035316
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`arrow-cpp` times out on `x86_64-darwin`, and it could barely be cached since Hydra is busy on staging-next.
