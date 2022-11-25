From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Fri, 25 Nov 2022 22:23:14 +0000
Message-ID: <201859.c1327914305@nixpkgs.nixlore.dev>
In-Reply-To: <201859@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#issuecomment-1327914305
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > @abathur This PR breaks all packages using resholve. Can resholve be built with python3?
> > 
> > 
> > No. Its core dependency is py27.
> 
> But Oil uses Python 3.

No, it doesn't. http://www.oilshell.org/blog/2018/03/04.html#faq
