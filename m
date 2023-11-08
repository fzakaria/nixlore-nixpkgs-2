From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qutebrowser-qt5: replace qt5.qutebrowser
Date: Wed, 08 Nov 2023 05:00:51 +0000
Message-ID: <251671.c1801088368@nixpkgs.nixlore.dev>
In-Reply-To: <251671@nixpkgs.nixlore.dev>
References: <251671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251671#issuecomment-1801088368
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Which is worse, a top-level attr or a non qt package in the qt5 set
> 
> We have plenty of packages besides python in the pythonPackages set.
> 
> Indeed, the difference between `python310Packages` and `python311Packages` is _precisely_ which version of python your python-using package uses.

Python programs are not supposed to be in pythonPackages, only modules.
