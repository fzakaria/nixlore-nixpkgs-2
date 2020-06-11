From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildPythonPackage: use python-build instead of pip in build phase
Date: Thu, 11 Jun 2020 12:47:07 +0000
Message-ID: <90132.c642622848@nixpkgs.nixlore.dev>
In-Reply-To: <90132@nixpkgs.nixlore.dev>
References: <90132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90132#issuecomment-642622848
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added package in f3a693122c38f8baabebb97ac31bbb7d0237e0fa. Bootstrapping may be challenging because of the dependencies it has, although, its not much different from how we do it now with setuptools and pip.
