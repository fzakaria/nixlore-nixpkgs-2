From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mediatomb: Improve service + add gerbera support and tests
Date: Thu, 08 Oct 2020 17:04:41 +0000
Message-ID: <93450.c705702730@nixpkgs.nixlore.dev>
In-Reply-To: <93450@nixpkgs.nixlore.dev>
References: <93450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93450#issuecomment-705702730
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Have you tried building the docs with this?
> 
> I thought this was covered by the actual build process.
> So I probably did not then, sorry ¯_(ツ)_/¯.

No worries. If anything, its a failure of automated testing and a weird doc format (hopefully not much longer, https://github.com/NixOS/nixpkgs/pull/88488 and https://github.com/NixOS/rfcs/pull/72).

> How does one build the documentation? Is that [1]?
> 
> [1] https://nixos.org/manual/nixpkgs/stable/#chap-contributing

I built the manpages like this: `cd nixos; nix-build release.nix --attr manpage`. But the way its documented probably also works.
