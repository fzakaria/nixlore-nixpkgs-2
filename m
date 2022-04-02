From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fenics: fix build, pin to older boost
Date: Sat, 02 Apr 2022 21:39:42 +0000
Message-ID: <166728.c1086728928@nixpkgs.nixlore.dev>
In-Reply-To: <166728@nixpkgs.nixlore.dev>
References: <166728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166728#issuecomment-1086728928
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds for me, nixos x86_64.

Can't say I totally understand why the test is a _nixos_ test. Would have thought all it does could have been done as a standard passthru test and in theory worked for macos too (if fenics weren't broken there).
