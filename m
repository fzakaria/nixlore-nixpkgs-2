From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Imagemagick: add curl dependency
Date: Sat, 26 Feb 2022 03:49:27 +0000
Message-ID: <161878.c1051554108@nixpkgs.nixlore.dev>
In-Reply-To: <161878@nixpkgs.nixlore.dev>
References: <161878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161878#issuecomment-1051554108
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That it's added to buildInputs of any reverse dependency, which is a problem if e.g. a different version of curl is supposed to be used.
