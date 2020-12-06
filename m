From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python.pkgs.pikepdf: 1.18.0 -> 2.2.0
Date: Sun, 06 Dec 2020 10:29:13 +0000
Message-ID: <105977.c739483316@nixpkgs.nixlore.dev>
In-Reply-To: <105977@nixpkgs.nixlore.dev>
References: <105977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105977#issuecomment-739483316
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> pdfarranger works.
> Where does the qpdf dependency come from ? It is not mentioned in the release notes.

Somehow I got an error before that I can't reproduce anymore related to qpdf when I launched pdfarranger. I removed it now. Also the comment near the `sed` commands to pikepdf's `setup.py` now include a comment saying these should be removed when staging since wheel is updated in staging. Now when I think about it, perhaps I should push these updates to https://github.com/NixOS/nixpkgs/pull/105584 ?
