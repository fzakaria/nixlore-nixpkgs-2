From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2022-09-15
Date: Tue, 20 Sep 2022 08:07:48 +0000
Message-ID: <191339.c1251992337@nixpkgs.nixlore.dev>
In-Reply-To: <191339@nixpkgs.nixlore.dev>
References: <191339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191339#issuecomment-1251992337
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] After the `python-updates` merge `opencv` broke.  That seems rather "suspicious", but I could reproduce the issue locally and I found it upstream as well (unsolved, so far): https://github.com/opencv/opencv/issues/22449
~Maybe some of the hashes unexpectedly match a sloppy regexp, or issues like that; who knows.~

  ~EDIT: the `.cmake` inside cmake might be broken.~
