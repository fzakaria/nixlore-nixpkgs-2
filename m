From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-21.05] exiv2: 0.27.3 -> 0.27.4
Date: Sat, 03 Jul 2021 22:14:06 +0000
Message-ID: <128675.c873477536@nixpkgs.nixlore.dev>
In-Reply-To: <128675@nixpkgs.nixlore.dev>
References: <128675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128675#issuecomment-873477536
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And as with seemingly everything today it can be solved by adding `libiconv` to `buildInputs`. Though this fix should probably be sent to `master` before it makes its way back here.

Curious why this package uses `propagatedBuildInputs` for its other dependencies.
