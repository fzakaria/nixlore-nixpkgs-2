From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.generators: add toTOML
Date: Wed, 10 Apr 2024 21:17:02 +0000
Message-ID: <243390.c2048450067@nixpkgs.nixlore.dev>
In-Reply-To: <243390@nixpkgs.nixlore.dev>
References: <243390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243390#issuecomment-2048450067
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As the primary maintainer of most of `lib` and the original author of `pkgs.formats`, I really think `pkgs.formats` is best practice now. And we don't need to deprecate `lib.generators` right now, but it definitely wouldn't need an RFC, it's nothing unusual to deprecate parts of `lib`.
