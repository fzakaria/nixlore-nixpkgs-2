From: "batonac" <batonac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Postman cannot be downloaded from nixpkgs.
Date: Thu, 12 Oct 2023 12:49:05 +0000
Message-ID: <259147.c1759551149@nixpkgs.nixlore.dev>
In-Reply-To: <259147@nixpkgs.nixlore.dev>
References: <259147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259147#issuecomment-1759551149
X-GitHub-Login: batonac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm working on packaging `bruno` now.

Nice tip on `bruno` @johnrichardrinehart.

I'm wondering what's so bad about option 1. Postman is a proprietary service and the client app is main just a client. Are there scenarios where users need to retain a certain version?

Or is the concern that changes between postman binary releases will break the `nixpkgs` script?
 
Postman's builds of the latest versions appear to be always available at permalinks https://dl.pstmn.io/download/latest/linux_64 and https://dl.pstmn.io/download/latest/linux_arm64

As far as encouraging the alternatives, could a corresponding note be included in the nix package description promoting open-source alternatives like `bruno`? Or does that go against Nix policies?
