From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.domeneshop: 0.4.2 -> 0.4.3
Date: Sat, 19 Nov 2022 23:08:05 +0000
Message-ID: <200681.c1320989147@nixpkgs.nixlore.dev>
In-Reply-To: <200681@nixpkgs.nixlore.dev>
References: <200681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200681#issuecomment-1320989147
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got [upstream](https://github.com/domeneshop/python-domeneshop/issues/2) to fix it. I'm now force-pushing the PR to instead update `domeneshop`. A quick grep shows me that these packages still use `urllib3[secure]` in my local checkout:

* runway-python
* tank-utility
* selenium

After a `git pull` i see that selenium has been patched, and both runway-python and tank-utility seems to build fine.
