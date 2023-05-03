From: "kalebpace" <kalebpace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] balena-cli: 15.1.1 -> 15.2.2
Date: Wed, 03 May 2023 19:44:18 +0000
Message-ID: <229717.c1533630031@nixpkgs.nixlore.dev>
In-Reply-To: <229717@nixpkgs.nixlore.dev>
References: <229717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229717#issuecomment-1533630031
X-GitHub-Login: kalebpace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, the Windows support seems strange... Was it tested with `pkgsCross.mingwW64.balena-cli` when it was first introduced?

It was not. This is one of my first contributed packages and I made a few errant assumptions when including it. So I figured it best to remove it now.
