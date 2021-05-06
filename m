From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python2Packages.PyJWT fails to build
Date: Thu, 06 May 2021 11:37:02 +0000
Message-ID: <121883.c833454060@nixpkgs.nixlore.dev>
In-Reply-To: <121883@nixpkgs.nixlore.dev>
References: <121883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121883#issuecomment-833454060
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is the actual bug that `nixops` depends on python2 `adal` when it shouldn't?

No, `nixops` refers to version 1.7 which uses Python 2 while `nixopsUnstable` refers to version 2.0 which uses Python 3.
