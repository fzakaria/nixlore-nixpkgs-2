From: "Necoro" <Necoro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: munin should not pull in Ruby, Python and Java unconditionally
Date: Sat, 22 Apr 2023 19:19:13 +0000
Message-ID: <227366.c1518737899@nixpkgs.nixlore.dev>
In-Reply-To: <227366@nixpkgs.nixlore.dev>
References: <227366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227366#issuecomment-1518737899
X-GitHub-Login: Necoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe the ./nixos/tests/munin.nix catches that?

This test is btw also broken: it yields an empty result. 

(@domenkozar, @edolstra: You are listed as maintainers on the `tests/munin.nix`. Are you ok when I include the test in my "munin cleanup"-spree? Do you want to remain as maintainer of this test?)
