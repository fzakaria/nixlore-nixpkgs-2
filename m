From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xscreensaver warning
Date: Thu, 15 Jul 2021 20:20:48 +0000
Message-ID: <130218.c880987437@nixpkgs.nixlore.dev>
In-Reply-To: <130218@nixpkgs.nixlore.dev>
References: <130218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130218#issuecomment-880987437
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm, even if the wrapper is earlier in the PATH?

Original `xscreensaver-auth` is located in the internal `libexec` folder and not available in the PATH.
