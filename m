From: "kwaerner" <kwaerner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba4: Properly use Python 3 and fix PYTHONPATH
Date: Wed, 28 Jul 2021 21:12:51 +0000
Message-ID: <108177.c888625074@nixpkgs.nixlore.dev>
In-Reply-To: <108177@nixpkgs.nixlore.dev>
References: <108177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108177#issuecomment-888625074
X-GitHub-Login: kwaerner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dasJ Did you find another way to do this? I tried your solution in [#105486 (comment)](https://github.com/NixOS/nixpkgs/pull/105486#issuecomment-748497131) and it works, but I am running on ARM and recompiling on every new Samba version is not feasible. Since samba-tool crashes without these changes, I think something needs fixing in the package right?
