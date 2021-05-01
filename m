From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Automatically formatting nixpkgs
Date: Sat, 01 May 2021 15:23:12 +0000
Message-ID: <120832.c830649316@nixpkgs.nixlore.dev>
In-Reply-To: <120832@nixpkgs.nixlore.dev>
References: <120832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120832#issuecomment-830649316
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abathur the [apache file](https://github.com/Kiwi/lol-nix-formatter/blob/master/apache.nix) formats nicely for me on 1.2.0.

[This file](http://ix.io/2LFZ) has some syntax problems (`flake = value` lacks a `;` and I think threre's a dangling `}`), so I'm not sure how useful it can be as a test.

Would be really good to follow-up on it though, to ensure nixpkgs-fmt is behaving correctly.
