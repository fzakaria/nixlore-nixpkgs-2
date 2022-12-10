From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proj: 9.1.0 -> 9.1.1
Date: Sat, 10 Dec 2022 18:40:24 +0000
Message-ID: <204148.c1345358899@nixpkgs.nixlore.dev>
In-Reply-To: <204148@nixpkgs.nixlore.dev>
References: <204148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204148#issuecomment-1345358899
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@imincik I doubt there would be any harm in adding the package test in another PR. It should be possible to use the `finalPackage` mechanism (https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes) to refer to the _actual_ package in question though as opposed to the `callPackage` trick, leaving no need for a separate file.
