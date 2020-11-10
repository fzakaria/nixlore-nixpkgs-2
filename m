From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell: Add hoogle option to developPackage
Date: Tue, 10 Nov 2020 14:53:40 +0000
Message-ID: <103061.r527274011@nixpkgs.nixlore.dev>
In-Reply-To: <103061@nixpkgs.nixlore.dev>
References: <103061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103061#pullrequestreview-527274011
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I left a few comments.

Also, it would be nice if you wrote some documentation for end users who want to use Hoogle.  Could you add a sentence or two for what an end user would be able to do by enabling the `withHoogle` option?  I'm guessing the idea is that they now get a `hoogle` in their path with a database of all dependencies?

It'd also be nice to have a test for `developPackage` (similar to the test for `shellFor`), but that's more of a wish-list type thing.  Not having a test shouldn't block this from being merged in.
