From: "jorsn" <jorsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix picard crash: use consistent qt5 version
Date: Wed, 07 Oct 2020 13:20:08 +0000
Message-ID: <99465.c704930851@nixpkgs.nixlore.dev>
In-Reply-To: <99465@nixpkgs.nixlore.dev>
References: <99465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99465#issuecomment-704930851
X-GitHub-Login: jorsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is done because it is a requirement that all packages come from the same package set.

This is the same issue as which `callPackage` to use. If you use `python*Packages.callPackage` in the end, I don't see any problem in using @doronbehr's proposal. In the end it is the same as inheriting `pythonPackages`.
