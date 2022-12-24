From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkcord4: install desktop item and icons, optional libadwaita
Date: Sat, 24 Dec 2022 05:41:53 +0000
Message-ID: <205632.c1364466793@nixpkgs.nixlore.dev>
In-Reply-To: <205632@nixpkgs.nixlore.dev>
References: <205632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205632#issuecomment-1364466793
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are there any other problems? Is the only problem that end users require libadwaite to be installed? Then that would not apply to nixpkgs.

It's a policy issue, given the discussion in the issue mentioned above, I would tend to honor the upstream defaults as we  do not want extra maintenance cost which comes with the fact this program do not want to maintain libadwaita integration IMHO.

It's easier to say: it has a libadwaita integration which is known to not be used actively by developers, here be dragons. Rather than enable it by default and pouring bug reports, which could bring the developer to pull out this integration, etc.

I am in favor of this change and honoring upstream wishes here.
