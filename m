From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xmrig: init
Date: Tue, 26 Oct 2021 22:51:55 +0000
Message-ID: <142891.c952387663@nixpkgs.nixlore.dev>
In-Reply-To: <142891@nixpkgs.nixlore.dev>
References: <142891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142891#issuecomment-952387663
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @aanderse You mentioned the `pass` configuration. I've never used it as I have been mining on open pools. What are your thoughts on it?

We don't want users pushing credentials into the nix store. You could create an option to provide `passwordFile` values and then use `jq` to substitute out the value in a `preStart` script. That could be done in a later PR, though.

Have you tested that the manual & release notes build + look correct?

Please rebase and I think we're good to merge :+1:
