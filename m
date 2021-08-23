From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghc: enable build on aarch64-darwin (aka Apple Silicon)
Date: Mon, 23 Aug 2021 15:25:04 +0000
Message-ID: <135345.c903873444@nixpkgs.nixlore.dev>
In-Reply-To: <135345@nixpkgs.nixlore.dev>
References: <135345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135345#issuecomment-903873444
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reworked the PR to use `ghc8105Binary` only to bootstrap `aarch64-darwin`.
