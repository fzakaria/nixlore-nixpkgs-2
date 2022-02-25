From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.bpycv: init at 0.2.43
Date: Fri, 25 Feb 2022 15:05:41 +0000
Message-ID: <153896.c1050932778@nixpkgs.nixlore.dev>
In-Reply-To: <153896@nixpkgs.nixlore.dev>
References: <153896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153896#issuecomment-1050932778
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The zcs test script is provided by upstream and it seems it is an implementation failure on their side

Edit: I just took a look and it seems that it's a breakage of yaml that now requires a loader on the load function [1]

[1] https://github.com/DIYer22/zcs/blob/25b49ee65ba1824d934b27e4ac9dd64b9795597e/test/test_zcs.py#L68
