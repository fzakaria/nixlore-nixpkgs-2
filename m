From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tesseract: 3.05.00 -> 4.1.1
Date: Fri, 27 Nov 2020 17:51:46 +0000
Message-ID: <105089.c734937260@nixpkgs.nixlore.dev>
In-Reply-To: <105089@nixpkgs.nixlore.dev>
References: <105089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105089#issuecomment-734937260
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't really matter how v4 works, the change is bogus anyway: tesseract v4 is available as `tesseract4` in `nixpkgs`. If the maintainers feel like that should become the new default, that's fine, however this only adds a second derivation for tesseract4.

cc @ryantm I guess that this case should be supported by r-ryantm :)
