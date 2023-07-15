From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdal: 3.7.0 -> 3.7.1 and add package tests
Date: Sat, 15 Jul 2023 21:21:42 +0000
Message-ID: <243422.c1636888757@nixpkgs.nixlore.dev>
In-Reply-To: <243422@nixpkgs.nixlore.dev>
References: <243422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243422#issuecomment-1636888757
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > What's the reason for the backport label?
> 
> It is bug fix release and it meets [backporting criteria](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#criteria-for-backporting-changes).

as far as I can tell 3.7.0 was not backported, so backporting 3.7.1 only makes sense if 3.7.0 is already in 23.05
