From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildDartPackage: init, dart-sass: init at 1.26.10
Date: Thu, 22 Apr 2021 17:46:38 +0000
Message-ID: <92814.c825057852@nixpkgs.nixlore.dev>
In-Reply-To: <92814@nixpkgs.nixlore.dev>
References: <92814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92814#issuecomment-825057852
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it feasible to fetch and hash the packages individually?

Right now if a package changes, there's no way to know what happened, let alone recover. Large (fragile) fixed-output derivations do make builds unreproducible.
