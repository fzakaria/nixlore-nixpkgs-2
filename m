From: "rprospero" <rprospero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Qt 6
Date: Mon, 13 Sep 2021 11:43:28 +0000
Message-ID: <108008.c918109642@nixpkgs.nixlore.dev>
In-Reply-To: <108008@nixpkgs.nixlore.dev>
References: <108008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108008#issuecomment-918109642
X-GitHub-Login: rprospero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I was in a situation where I needed to urgently work on a Qt6 project, so I threw together [something](https://gist.github.com/rprospero/dd8e16bad9f842409c85e63ade31c355) that allowed me to at least compile and run Qt6 code.  It's **terrible** (it downloads the pre-built Qt6 binaries and patches them, instead of actually building Qt6), but, if you're in the same situation, it might help you out until some competent comes along and does this properly.
