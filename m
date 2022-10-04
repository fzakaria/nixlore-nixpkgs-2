From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce mkBinaryCache function
Date: Tue, 04 Oct 2022 11:31:02 +0000
Message-ID: <194345.r1129729099@nixpkgs.nixlore.dev>
In-Reply-To: <194345@nixpkgs.nixlore.dev>
References: <194345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194345#pullrequestreview-1129729099
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overall I guess I'm a bit unclear on the use case for this being in nixpkgs... you've put it into `build-support`, but nothing in nixpkgs uses it in order to build any packages.  Is there some future package, to be in nixpkgs, which needs this in order to support its build?  The use case mentioned at the top of the PR talks about a CI system, but presumably that is site-specific to your organization, right?

I'm also a bit unsure about the use of recursive nix (although it is not IFD/EBEB) and the assumptions about the (AFAICT undocumented/unspecified) structure of narinfo files.
