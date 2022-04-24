From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.pytorch: migrate to cudaPackages
Date: Sun, 24 Apr 2022 12:27:35 +0000
Message-ID: <168745.c1107831240@nixpkgs.nixlore.dev>
In-Reply-To: <168745@nixpkgs.nixlore.dev>
References: <168745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168745#issuecomment-1107831240
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh 

> Might want to write a function that takes a list of sets and a list of packages and tests for every package whether it is equal in every set.

1. I have a feeling that referential equality is somehow more appropriate? Except we're relying on nix's internals
2. If we compare the packages, we'd be at risk of getting that `refusing to evaluate` error again 🤔
