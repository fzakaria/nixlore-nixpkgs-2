From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lexicon: 3.9.4 -> 3.11.2
Date: Mon, 13 Jun 2022 15:48:44 +0000
Message-ID: <176287.c1154089282@nixpkgs.nixlore.dev>
In-Reply-To: <176287@nixpkgs.nixlore.dev>
References: <176287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176287#issuecomment-1154089282
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @blitz @flyfloh If you don't want to maintain those Python packages then we should open a PR removing lexicon instead.

My Python packaging skill set is not good enough to maintain these, especially since I have no way to test softlayer support. Given that `lexicon` is reasonably easy to build outside of nixpkgs with poetry and no one except us cared when lexicon was broken, I'm actually inclined to remove it.

@flyfloh ?
