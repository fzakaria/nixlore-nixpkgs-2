From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 0ad: fix icon install path
Date: Wed, 09 Nov 2022 22:16:17 +0000
Message-ID: <200438.c1309453113@nixpkgs.nixlore.dev>
In-Reply-To: <200438@nixpkgs.nixlore.dev>
References: <200438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200438#issuecomment-1309453113
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the regex `/\d+x\d+/[^a*]` in nixpkgs reveals that there are some other packages with this issue:

* `quartus-prime`
* `tome4`

Will investigate them as well in the coming days.
