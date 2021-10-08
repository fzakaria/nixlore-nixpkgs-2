From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.mypy-zope: init 0.3.2
Date: Fri, 08 Oct 2021 12:27:53 +0000
Message-ID: <140627.c938603514@nixpkgs.nixlore.dev>
In-Reply-To: <140627@nixpkgs.nixlore.dev>
References: <140627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140627#issuecomment-938603514
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please mark python-language-server as disabled if python is at least 3.9. I think the following snipped should do that:
> 
> ```nix
> disabled = pythonAtLeast "3.9";
> ```

It's already there.
https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/python-language-server/default.nix#L26
