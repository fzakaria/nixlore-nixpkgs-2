From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdal: 3.7.0 -> 3.7.1 and add package tests
Date: Mon, 17 Jul 2023 07:35:03 +0000
Message-ID: <243422.c1637524942@nixpkgs.nixlore.dev>
In-Reply-To: <243422@nixpkgs.nixlore.dev>
References: <243422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243422#issuecomment-1637524942
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > What's the reason for the backport label?
> > 
> > 
> > It is bug fix release and it meets [backporting criteria](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#criteria-for-backporting-changes).
> 
> as far as I can tell 3.7.0 was not backported, so backporting 3.7.1 only makes sense if 3.7.0 is already in 23.05

Unfortunately you are right. Thank you. I apologize @risicle . I somehow forgot that 3.7 hasn't made it to 23.05.

Backport label was removed.
