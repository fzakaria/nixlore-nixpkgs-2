From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3.9-watchdog-2.1.6` testing phase fails
Date: Fri, 26 Nov 2021 23:44:32 +0000
Message-ID: <147170.c980469024@nixpkgs.nixlore.dev>
In-Reply-To: <147170@nixpkgs.nixlore.dev>
References: <147170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147170#issuecomment-980469024
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the third compilation of the package succeeded, => the test is probably just flaky (I suppose it would be possible to mark this test as flaky (`pytest.mark.xfail(strict=False)`), if it also sometimes fails on hydra or for multiple users repeatedly).
