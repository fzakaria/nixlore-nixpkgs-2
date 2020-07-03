From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages: don't recurseIntoAttrs
Date: Fri, 03 Jul 2020 23:14:18 +0000
Message-ID: <92099.c653693676@nixpkgs.nixlore.dev>
In-Reply-To: <92099@nixpkgs.nixlore.dev>
References: <92099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92099#issuecomment-653693676
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For applications which use python2, some of the package set will still be built. The major changes is that not all of the python2 packages will be built. 

I'm not a fan of spending much time to extend python2's usage, which is why I opened this PR :). So I don't see python2 packages when doing `nixpkgs-review`. But I will still see top-level attributes still.
