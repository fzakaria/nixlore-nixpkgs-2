From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mathematica{9,10,11}: deprecate phases
Date: Wed, 31 May 2023 07:22:24 +0000
Message-ID: <213235.r1452384912@nixpkgs.nixlore.dev>
In-Reply-To: <213235@nixpkgs.nixlore.dev>
References: <213235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213235#pullrequestreview-1452384912
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is a binary package that does not need configuring and building, so removing `phases` in this case should come with two additions, i.e.

```
dontConfigure = true;

dontBuild = true;
```
