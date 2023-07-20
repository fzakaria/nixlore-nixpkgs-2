From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.yarl: 1.8.2 -> 1.9.2
Date: Thu, 20 Jul 2023 22:01:56 +0000
Message-ID: <234880.c1644666765@nixpkgs.nixlore.dev>
In-Reply-To: <234880@nixpkgs.nixlore.dev>
References: <234880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234880#issuecomment-1644666765
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this should have been two separate commits.

Do you mean have the change to aiohttp in a separate commit from the update of yarl? I don't know: the patch to aiohttp is specifically needed to support the newer version of yarl, so keeping them together seems to make the history more useful IMHO.

Is there a particular scenario where separate commits would have been more helpful? I guess in a world where aiohttp has already been updated beyond 3.8.4, you might want to cherry-pick the update of yarl without also getting the patch - but we're unlikely to end up in that situation?
