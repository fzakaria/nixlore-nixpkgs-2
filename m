From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/node-red: add module
Date: Thu, 08 Apr 2021 19:26:15 +0000
Message-ID: <116578.r631750424@nixpkgs.nixlore.dev>
In-Reply-To: <116578@nixpkgs.nixlore.dev>
References: <116578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116578#pullrequestreview-631750424
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for your contribution to nixpkgs! I have left a few comments I hope you find helpful.

I'm not familiar with `node-red` so personally I would feel much better with a NixOS test which demonstrates usage of this service and proves your module works on a going forward basis. Future PRs against this module, or against the `node-red` package could then be validated against your NixOS test.
