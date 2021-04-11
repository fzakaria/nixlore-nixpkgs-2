From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: djbdns' tinydns does not answer requests after a few requests
Date: Sun, 11 Apr 2021 14:36:50 +0000
Message-ID: <119066.c817318158@nixpkgs.nixlore.dev>
In-Reply-To: <119066@nixpkgs.nixlore.dev>
References: <119066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119066#issuecomment-817318158
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have 30286ebcc178aec1fb3797ba3ec88cf75feb282b in my server that's using djbdns yet, so haven't noticed this problem.  But four web citations is enough to convince me it's a real issue.

Can we add a loop in the nixos test to capture the bug?  If so then I think a patch that makes the test pass is a pretty easy sell.

Thanks for documenting this so thoroughly!
