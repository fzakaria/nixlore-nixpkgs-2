From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-copilot-cli: drop
Date: Sat, 09 Sep 2023 22:52:47 +0000
Message-ID: <254300.c1712656889@nixpkgs.nixlore.dev>
In-Reply-To: <254300@nixpkgs.nixlore.dev>
References: <254300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254300#issuecomment-1712656889
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure about maliciously

It says `license = licenses.free`. The only reason to do so is if you want to hide that it's unfree. Otherwise not setting `meta.license` would have the same effect.



> Maybe we just mark as unfree instead?

I'm not willing to help fix this package that added 3k lines to nixpkgs while removing it from `nodePackages`
