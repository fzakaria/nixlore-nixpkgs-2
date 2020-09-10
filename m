From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] haskellPackages.hakyll: fix build
Date: Thu, 10 Sep 2020 14:16:44 +0000
Message-ID: <97563.c690319214@nixpkgs.nixlore.dev>
In-Reply-To: <97563@nixpkgs.nixlore.dev>
References: <97563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97563#issuecomment-690319214
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hakyll builds just fine in LTS-16.12, which Nixpkgs is based on. It seems to have been broken by https://github.com/NixOS/nixpkgs/pull/96560/commits/05bf5320827b3105abfc450da60228ca01f90c2f.

I would expect that updates on top of stackage are opt-in. Doing it that way increases the chance that stackage builds successfully, which has most of the important packages.
