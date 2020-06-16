From: "dmrauh" <dmrauh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build simpy
Date: Tue, 16 Jun 2020 10:47:17 +0000
Message-ID: <90494.c644687297@nixpkgs.nixlore.dev>
In-Reply-To: <90494@nixpkgs.nixlore.dev>
References: <90494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90494#issuecomment-644687297
X-GitHub-Login: dmrauh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Simpy is now building, but importing and using it in Python yields another error: `ModuleNotFoundError: No module named 'pkg_resources'`, which seems to stem from a „broken“ `setuptools` package as far as my research led me. So maybe something with the `setuptools_scm` package may not be right?
