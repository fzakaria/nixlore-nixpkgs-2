From: "yaymukund" <yaymukund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions/rust-analyzer: pin rollup dep to avoid regression.
Date: Sun, 08 Aug 2021 13:10:32 +0000
Message-ID: <133122.c894795411@nixpkgs.nixlore.dev>
In-Reply-To: <133122@nixpkgs.nixlore.dev>
References: <133122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133122#issuecomment-894795411
X-GitHub-Login: yaymukund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That makes sense. I suppose the long-term solution will be to switch to `buildVscodeMarketplaceExtension` or perhaps bundle it in https://github.com/oxalica/rust-overlay [1] once it leaves nightly / preview status.

1: while we're here, thanks for writing / maintaining that overlay
