From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia_18-bin: add darwin support
Date: Sun, 11 Dec 2022 03:35:43 +0000
Message-ID: <205584.r1212639435@nixpkgs.nixlore.dev>
In-Reply-To: <205584@nixpkgs.nixlore.dev>
References: <205584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205584#pullrequestreview-1212639435
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

As the darwin builds involves (nearly) no patching and mangling, I think we can trust upstream to provide at least working binaries. Cutting the trouble of running the lengthy and likely failing tests. But if they somehow magically pass without us doing anything, I'd like to flip that switch on.

Reviewed-by: NickCao <NickCao@users.noreply.github.com>
