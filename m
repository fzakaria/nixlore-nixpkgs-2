From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Download for oraclejdk8 fails
Date: Mon, 26 Sep 2022 21:27:03 +0000
Message-ID: <193053.c1258652363@nixpkgs.nixlore.dev>
In-Reply-To: <193053@nixpkgs.nixlore.dev>
References: <193053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193053#issuecomment-1258652363
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strictly speaking this is intended behaviour: Nix stopped and printed this message, which it is supposed to do unless the correct file is manually downloaded. OTOH it's asking for an obsolete build, which you can nonetheless find under [Java Archive](https://www.oracle.com/java/technologies/downloads/archive/). (requires creating an account with Oracle either way) Should I treat this as an out-of-date package report then?

ftr I was able to reproduce the issue as well as download and add to the Nix store the file in question.
