From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] autoconf: 2.70 -> 2.71
Date: Tue, 27 Apr 2021 08:28:42 +0000
Message-ID: <111431.c827421410@nixpkgs.nixlore.dev>
In-Reply-To: <111431@nixpkgs.nixlore.dev>
References: <111431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111431#issuecomment-827421410
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recently learned there's an upcoming freeze for 21.05 (see [the post on discourse](https://discourse.nixos.org/t/21-05-release-schedule/12528)). It'd be nice to have Apple Silicon support in the stable branch, so I'd like to get this supporting PR merged before the April 30 deadline.

The python change is currently conflicting, and also not directly related to the autoconf change. Maybe we should make that a different PR?

In the last autoconf update in #106663 there was some breakage, but it was also the first update in many years. This update was around 2 months after that. Hopefully all the hard work is already done there won't be much fallout. cc @alyssais as someone with experience with autoconf.
