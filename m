From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: use outputDoc = "devdoc" instead of moveToOutput
Date: Wed, 17 Aug 2022 11:43:23 +0000
Message-ID: <187042.c1217899724@nixpkgs.nixlore.dev>
In-Reply-To: <187042@nixpkgs.nixlore.dev>
References: <187042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187042#issuecomment-1217899724
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please check the latest commit

if we don't want to move the whole dir then we will have to move files ending in these and more
```
$ dir | rev | cut -d. -f1 | rev | sort | uniq
css
devhelp2
html
js
json
png
woff
woff2
```
