From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python packages set: major upgrades
Date: Sun, 11 Apr 2021 18:23:15 +0000
Message-ID: <117452.c817350804@nixpkgs.nixlore.dev>
In-Reply-To: <117452@nixpkgs.nixlore.dev>
References: <117452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117452#issuecomment-817350804
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer Your pycairo bump broke `python2.pkgs.pycairo`: https://github.com/NixOS/nixpkgs/issues/119174
We'll need to package the last version with support for Python 2.
