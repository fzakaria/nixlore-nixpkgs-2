From: "dnicolodi" <dnicolodi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meson: build fails with python 3.12
Date: Mon, 02 Oct 2023 16:19:13 +0000
Message-ID: <253751.c1743321252@nixpkgs.nixlore.dev>
In-Reply-To: <253751@nixpkgs.nixlore.dev>
References: <253751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253751#issuecomment-1743321252
X-GitHub-Login: dnicolodi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, it is not necessary to import `setuptools`. `setuptools` have some magic (details provided on request) to inject its `distutils` copy in the Python path. The solution I proposed is tested. Do you have any evidence that it does not work?
