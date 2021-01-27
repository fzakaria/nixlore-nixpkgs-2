From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Adds Haskell generic builder argument modifier
Date: Wed, 27 Jan 2021 13:37:36 +0000
Message-ID: <109059.c768290370@nixpkgs.nixlore.dev>
In-Reply-To: <109059@nixpkgs.nixlore.dev>
References: <109059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109059#issuecomment-768290370
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for taking a while to review this.

I think the documentation is really easy to understand, so I am going to go ahead and merge this in!  Thanks for taking the time to put this together!

It would be nice to have a test for this (since the problem it solves is somewhat non-trivial), but given that it would implicitly require IFD, we can't really have it run on Hydra.
