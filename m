From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: Update meta and add changelog url
Date: Wed, 07 Dec 2022 15:33:03 +0000
Message-ID: <204903.c1341142088@nixpkgs.nixlore.dev>
In-Reply-To: <204903@nixpkgs.nixlore.dev>
References: <204903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204903#issuecomment-1341142088
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-repl> map (x: x.meta.changelog) [ python37 python38 python39 python310 python311 python312 ]
[
 "https://docs.python.org/release/3.7.15/whatsnew/changelog.html"
 "https://docs.python.org/release/3.8.15/whatsnew/changelog.html"
 "https://docs.python.org/release/3.9.15/whatsnew/changelog.html"
 "https://docs.python.org/release/3.10.8/whatsnew/changelog.html"
 "https://docs.python.org/release/3.11.0/whatsnew/changelog.html"
 "https://docs.python.org/3.12/whatsnew/changelog.html#python-3-12-0-alpha-3"
]
