From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Figuring out *where* a package is marked as broken is difficult
Date: Wed, 28 Oct 2020 14:54:44 +0000
Message-ID: <100854.c717988314@nixpkgs.nixlore.dev>
In-Reply-To: <100854@nixpkgs.nixlore.dev>
References: <100854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100854#issuecomment-717988314
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that we impose such breakage on a whole set, which should perhaps trigger a different message - like what python says when you try to evaluate a python3 only package from `python2.pkgs`.
