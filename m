From: "jbalme" <jbalme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Thu, 21 Jan 2021 01:46:41 +0000
Message-ID: <100655.c764171701@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-764171701
X-GitHub-Login: jbalme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Steam was already bwraped, as you suggested, an for pressure-vessel that's unneeded

In case this is confusing, as our bwrap passes /nix through, anything that runs on "bare" NixOS will also run in the bwrap. In other words, Steam does not need to do anything special to launch pressure-vessel, for example, there's no need to "escape" the bwrap.

I'm curious how you got it to run outside the bwrap, I would have thought running it inside would have been easier, but I guess that would have required surgery on our bwrap implementation?
