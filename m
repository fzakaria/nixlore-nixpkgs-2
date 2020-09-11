From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] test-driver.py: fix VM state directory deletion
Date: Fri, 11 Sep 2020 08:23:29 +0000
Message-ID: <97346.c690951837@nixpkgs.nixlore.dev>
In-Reply-To: <97346@nixpkgs.nixlore.dev>
References: <97346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97346#issuecomment-690951837
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This merge [breaks some basic](https://hydra.nixos.org/eval/1612699#tabs-still-fail) tests (I checked a local revert). Unless we have a fix very soon (say, today), I suggest to revert it until the issue is resolved.

_I'm starting to get annoyed that I now have to revert channel blockers_ on a daily basis.
