From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] [staging] fetchFromGitHub: name source with content intristic to the value
Date: Fri, 07 Jan 2022 20:59:49 +0000
Message-ID: <153386.c1007736862@nixpkgs.nixlore.dev>
In-Reply-To: <153386@nixpkgs.nixlore.dev>
References: <153386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153386#issuecomment-1007736862
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't really have time ATM to write a properly long comment, but I propose we don't do this now, with 8-12 months to do something better and if that doesn't happen then we return to this and I, tail between my legs, apologize for the delay.

I would really like to not wait for almost another year to see something likely fall through. I'm not trying to disparage anyone who is working on nixos/nix, but the domain complexity, C++ complexity, and feature flag matrix usually means that things take a lot longer than hoped. And generally there are regressions introduced when features are implemented which further pushes back other work.

Also sounds like it wouldn't be additional work to "implement something better" after applying these changes.

I've already found a few dozen sha mismatches, so I would say this is an immediate win for people who maintain nixpkgs. 

People can opt-in to the old behavior by doing `name = "source";`

> Fetch outputs and commit message (but not full commit history!)

Unless git specific options are enabled, fetchFromGitHub just pulls down a tarball. So this isn't relevant. Along with point 3.
