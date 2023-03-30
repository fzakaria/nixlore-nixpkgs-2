From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildNodePackage produces `ENOTCACHED` when referring to the same package via different hashes (?)
Date: Thu, 30 Mar 2023 21:37:06 +0000
Message-ID: <223964.c1490999474@nixpkgs.nixlore.dev>
In-Reply-To: <223964@nixpkgs.nixlore.dev>
References: <223964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223964#issuecomment-1490999474
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be fixed by #214454 and another branch that I don't think has been PR'd yet

I'll try to get through those and get the fixes merged in the next few days (the FOD for `open-stage-control` is actually currently non-reproducible because of this and it's the exact same `color-name-1.1.3` dep funnily enough)
