From: "L-as" <L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Breaking change from 21.05 to 21.11: filesystem topology requirements
Date: Wed, 29 Dec 2021 21:46:32 +0000
Message-ID: <152615.c1002787737@nixpkgs.nixlore.dev>
In-Reply-To: <152615@nixpkgs.nixlore.dev>
References: <152615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152615#issuecomment-1002787737
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't "fix" the breakage, but I think you'd be much better off making your `/` a `tmpfs`. This should also solve your core issue.
