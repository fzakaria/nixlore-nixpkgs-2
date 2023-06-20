From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib.modules: usage of newly-private `pushDownProperties` function
Date: Tue, 20 Jun 2023 00:11:14 +0000
Message-ID: <238592.c1597898117@nixpkgs.nixlore.dev>
In-Reply-To: <238592@nixpkgs.nixlore.dev>
References: <238592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238592#issuecomment-1597898117
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your use case seems highly similar to
 - https://github.com/NixOS/nixpkgs/issues/231427

In that issue some of the same things are discussed, including the infinite recursion like you describe here.

What do you think of `mkDynamicMerge` proposed there as an alternative interface to support your use case? (Or maybe that should be called `mkLazyMerge` or whatever)
