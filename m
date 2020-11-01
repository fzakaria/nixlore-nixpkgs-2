From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling pyobjc on python3Packages
Date: Sun, 01 Nov 2020 01:34:33 +0000
Message-ID: <101360.c720012995@nixpkgs.nixlore.dev>
In-Reply-To: <101360@nixpkgs.nixlore.dev>
References: <101360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101360#issuecomment-720012995
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like the package is very much broken. It is marked with `disabled = !isPy3k;`, but the already build requires Python 3. Also, I don't think it can be completely built from a pypi fetch unless we package all the frameworks [1] separately. It should be easier to fetch from github and let them all build at once, I suppose.
> 
> cc @sauyon as maintainer
> 
> [1] [pypi.org/search/?q=pyobjc-framework&o=](https://pypi.org/search/?q=pyobjc-framework&o=)

Well, to late for that.
