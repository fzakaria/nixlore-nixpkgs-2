From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Wed, 23 Nov 2022 08:29:43 +0000
Message-ID: <201859.c1324701903@nixpkgs.nixlore.dev>
In-Reply-To: <201859@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#issuecomment-1324701903
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd propose the following process.  Keep creating individual pull requests that free packages of (transitive) python2 dependency, filed against master or staging as appropriate and not waiting for python2 marking.  And keep one meta-issue/PR like this one.  At some point we should get good enough to really merge marking `python2` as insecure (soon, I'd hope).
