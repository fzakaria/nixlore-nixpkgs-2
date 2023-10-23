From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] ROCm packages
Date: Mon, 23 Oct 2023 11:28:34 +0000
Message-ID: <197885.c1774988345@nixpkgs.nixlore.dev>
In-Reply-To: <197885@nixpkgs.nixlore.dev>
References: <197885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197885#issuecomment-1774988345
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like it's a nix derivation.
> Could you give me it so I can replicate this?

It's just my [nix configs](https://github.com/kurnevsky/nixfiles) where I added `torchWithRocm` to the [environment packages](https://github.com/kurnevsky/nixfiles/blob/bcbd6f98d40bb0bd2e11fb7aae4ff547f01b8f26/modules/desktop.nix#L259C13-L259C13).

> From a cursory look, either hip is actually not being found or the GPU target is not being specified.

I tried to specify target like [this](https://github.com/kurnevsky/nixfiles/blob/696cb791984b4ce21831dba60391f7e63ff0fb71/machines/pc/configuration.nix#L88-L97) but as I understand this target is enabled by default now. Anyway the same result with and without it.

> Also please list your GPU(s).

It's `7900 XTX`.
