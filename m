From: "flandweber" <flandweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC] fetchFromGitHub: normalize the revision to be consistent with fetchgit when fetchzip is used
Date: Wed, 30 Oct 2024 11:35:49 +0000
Message-ID: <257099.c2446754481@nixpkgs.nixlore.dev>
In-Reply-To: <257099@nixpkgs.nixlore.dev>
References: <257099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257099#issuecomment-2446754481
X-GitHub-Login: flandweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't feel strongly on this, but my intuition is that it's bad enough that commit hashes and references are passed as the same argument. I don't think this should be made less explicit.
Though of course you are right to push for consistency in behavior.
