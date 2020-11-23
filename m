From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.pyee: 7.0.4 -> 8.1.0
Date: Mon, 23 Nov 2020 14:28:55 +0000
Message-ID: <104452.r536522855@nixpkgs.nixlore.dev>
In-Reply-To: <104452@nixpkgs.nixlore.dev>
References: <104452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104452#pullrequestreview-536522855
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

seems to break the only downstream package, and related application

```
https://github.com/NixOS/nixpkgs/pull/104452
3 packages failed to build:
python37Packages.pyppeteer python38Packages.pyppeteer urlwatch

2 packages built:
python37Packages.pyee python38Packages.pyee
```
