From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.poetry-dynamic-versioning: fix build after last version bump
Date: Wed, 18 Jan 2023 02:12:29 +0000
Message-ID: <211155.c1386370766@nixpkgs.nixlore.dev>
In-Reply-To: <211155@nixpkgs.nixlore.dev>
References: <211155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211155#issuecomment-1386370766
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So `ibis-framework` wasn't broken by this PR, but I've got it fixed for Python 3.10 and I'll try for 3.11 too and open a new PR in a few days (I don't actually use it but I had some time and figured I'd help with some of the staging-next fallout)

Since a new PR to fix `ibis-framework` would require this one to be merged, it shouldn't hold up this PR
