From: "cgevans" <cgevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Markdown 3.2.2 fails tests with Python 3.6
Date: Mon, 17 May 2021 22:51:17 +0000
Message-ID: <123412.c842692644@nixpkgs.nixlore.dev>
In-Reply-To: <123412@nixpkgs.nixlore.dev>
References: <123412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123412#issuecomment-842692644
X-GitHub-Login: cgevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to be Nix-specific: building and running tests with `python setup.py test` in a virtualenv with `nix-shell -p python36` works.
