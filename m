From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: automatically md-convert option descriptions
Date: Fri, 05 Aug 2022 14:18:10 +0000
Message-ID: <183491.c1206510002@nixpkgs.nixlore.dev>
In-Reply-To: <183491@nixpkgs.nixlore.dev>
References: <183491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183491#issuecomment-1206510002
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
# fix up declaration paths in lazy options, since we don't eval them from a full nixpkgs dir
```
Can we avoid this ugliness, by evaluating the lazy options from the full nixpkgs dir? (not even sure what that means)
