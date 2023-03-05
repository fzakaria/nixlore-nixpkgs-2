From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nftables: add checkRuleset option
Date: Sun, 05 Mar 2023 16:02:15 +0000
Message-ID: <216531.c1455131670@nixpkgs.nixlore.dev>
In-Reply-To: <216531@nixpkgs.nixlore.dev>
References: <216531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216531#issuecomment-1455131670
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I completely regenerated the options based on the NixOS kernel config, which apparently does not have this option: 

```
$ zcat /proc/config.gz | grep NFT_COUNTER

$
```

Was this option possibly renamed in a more recent kernel version? Does this feature work on the default NixOS kernel? We should match whatever the nixos kernel supports as closely as possible in my opinion.

Otherwise there is always the option to disable the checks.
