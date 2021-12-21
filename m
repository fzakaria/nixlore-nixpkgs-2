From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freeimage: unstable-2020-07-04 -> unstable-2021-11-01
Date: Tue, 21 Dec 2021 23:34:03 +0000
Message-ID: <151592.c999165139@nixpkgs.nixlore.dev>
In-Reply-To: <151592@nixpkgs.nixlore.dev>
References: <151592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151592#issuecomment-999165139
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's an option.

It might be easier to feed `freeimage` an overridden `libraw` just meant for freeimage, though that solution could lead to diamond problems for people using both libraries down the line.

Another option would be to just.. wait a bit? Is there a particular hurry to get this `freeimage` update out? Everything might just work out if we wait for `libraw` to actually make a release with their new changes and we give gegl a chance to catch up with the changed interface.
