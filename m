From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.green: fix tests
Date: Fri, 17 Sep 2021 16:24:04 +0000
Message-ID: <138221.c921924585@nixpkgs.nixlore.dev>
In-Reply-To: <138221@nixpkgs.nixlore.dev>
References: <138221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138221#issuecomment-921924585
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can reproduce this failure on a machine with high core count (64).

That's certainly due to https://github.com/CleanCut/green/blob/ac9cd5ff007ee131e97f70c49c763f79f06ebf5a/green/test/test_integration.py#L28.
What should we do about it? We can skip the test entirely or ask upstream to use a fixed number instead of twice the number of CPUs.
