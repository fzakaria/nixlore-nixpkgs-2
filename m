From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: Update meta and add changelog url
Date: Wed, 07 Dec 2022 15:21:51 +0000
Message-ID: <204903.c1341125535@nixpkgs.nixlore.dev>
In-Reply-To: <204903@nixpkgs.nixlore.dev>
References: <204903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204903#issuecomment-1341125535
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-repl> map (x: x.meta.changelog) [ python37 python38 python39 python310 python311 python312 ]  
[ "https://docs.python.org/3.7/whatsnew/changelog.html#python-3-7-15-final" "https://docs.python.org/3.8/whatsnew/changelog.html#python-3-8-15-final" "https://docs.python.org/3.9/whatsnew/changelog.html#python-3-9-15-final" "https://docs.python.org/3.10/whatsnew/changelog.html#python-3-10-8-final" "https://docs.python.org/3.11/whatsnew/changelog.html#python-3-11-0-final" "https://docs.python.org/3.12/whatsnew/changelog.html#python-3-12-0-alpha-3" ]
