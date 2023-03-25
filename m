From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] lisp-modules: replace with an implementation based on github:uthar/nix-cl
Date: Sat, 25 Mar 2023 09:25:08 +0000
Message-ID: <218870.c1483774704@nixpkgs.nixlore.dev>
In-Reply-To: <218870@nixpkgs.nixlore.dev>
References: <218870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218870#issuecomment-1483774704
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I wonder if it is a good idea to soften the breaking changes. I.e. _move_ lispPackages to lispPackages-obsolete with a comment to remove in the next release. And maybe even have lispPackages_new-obsolete-layout? So that people can quickly get something-fixed and then migrate over a few months…
