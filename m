From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xmrig: init
Date: Mon, 25 Oct 2021 00:32:15 +0000
Message-ID: <141649.r787571868@nixpkgs.nixlore.dev>
In-Reply-To: <141649@nixpkgs.nixlore.dev>
References: <141649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141649#pullrequestreview-787571868
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi there. :wave:

I left a review on your module. I hope it helps! If you have any questions please don't hesitate to ask for clarification, help, etc...

Additional to the review I left I have some concerns about the [`pass`](https://xmrig.com/docs/miner/config/pool) option which takes a secret. Users should not be storing secrets in the nix store, which this module seems to encourage. Did you have any thoughts on how to work around that? I had a few, if you did not...

Let me know! Thanks :rocket:
