From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python{27,310}Packages.deprecation: remove unittest2, break on Python 2
Date: Thu, 01 Dec 2022 15:22:41 +0000
Message-ID: <202236.c1333931785@nixpkgs.nixlore.dev>
In-Reply-To: <202236@nixpkgs.nixlore.dev>
References: <202236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202236#issuecomment-1333931785
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hides the `unittest2` requirement inside of a `python2-modules` override

No need to add that override. Python 2 (especially `python2Packages`) us no longer maintained.
