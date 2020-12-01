From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: setuptools: sdist reproducibility
Date: Tue, 01 Dec 2020 13:57:18 +0000
Message-ID: <105502.c736567806@nixpkgs.nixlore.dev>
In-Reply-To: <105502@nixpkgs.nixlore.dev>
References: <105502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105502#issuecomment-736567806
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

50.3.1 is now in staging-next. https://github.com/NixOS/nixpkgs/pull/105584

As you linked to, this is in the end a distutils issue. That makes it a bit complicated, because distutils is moved out of cpython, which means any solution will likely be Python version dependent.
