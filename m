From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] lispPackagesLite: pure Nix: Common Lisp modules without QuickLisp
Date: Tue, 29 Nov 2022 07:03:53 +0000
Message-ID: <199851.c1330173460@nixpkgs.nixlore.dev>
In-Reply-To: <199851@nixpkgs.nixlore.dev>
References: <199851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199851#issuecomment-1330173460
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

README does not really add much clarity for me.

Basically: if it is a draft but PR to Nixpkgs, I want to plan for it either being used as a replacement lower level, or existing in parallel, and then I want to understand when you want which version. I don't think drop-in (or minimal-wrapper) lower level has that many requirements per se, although maybe more complicated evaluation is unfortunate.

It is definitely the least «lite» version, though, as it does interesting but complicated work in Nix (… to read the Nix code, I prefer to be sure it is reviewed against what exact goal, of course, thus asking which goals are the real load-bearing ones; looks like it ensures «foo-b & foo-c» is taken in preference to «foo-c» in a weird dependency chain just because of registry sorting, is this right?)

Or is it not supposed to be merged into Nixpkgs (e.g. because of a different license for Nix code)? Seems to plan otherwise, but again, I might be easily confused by this README.
