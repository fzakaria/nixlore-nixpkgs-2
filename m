From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport 22.11] fd: Point to the correct commit SHA for 8.5.3 release
Date: Wed, 14 Dec 2022 15:03:38 +0000
Message-ID: <206081.c1351576542@nixpkgs.nixlore.dev>
In-Reply-To: <206081@nixpkgs.nixlore.dev>
References: <206081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206081#issuecomment-1351576542
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make sure to always link to related PR's, in this case https://github.com/NixOS/nixpkgs/pull/204761

And generally these changes should be backported, ideally automatically, see [this manual section](https://nixos.org/manual/nixpkgs/stable/#submitting-changes-stable-release-branches). This way the backport commit links back to the same change on master.
