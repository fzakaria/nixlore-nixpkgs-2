From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: replace defunct git://github.com urls with https://
Date: Fri, 25 Mar 2022 06:56:19 +0000
Message-ID: <165691.c1078714404@nixpkgs.nixlore.dev>
In-Reply-To: <165691@nixpkgs.nixlore.dev>
References: <165691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165691#issuecomment-1078714404
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased and got rid of the meta.repository changes.

I also tried to run some of the generate.sh scripts but they also updated some (node) dependencies apart from the url change. @matejc you are maintaining nixui, do you think that is ok?

I could not find the maintainer of onlykey (`git grep maintainer pkgs/tools/security/onlykey` returns nothing). But the same problem exists there.
