From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pypy37: reinit
Date: Wed, 22 Dec 2021 07:46:48 +0000
Message-ID: <151652.c999356381@nixpkgs.nixlore.dev>
In-Reply-To: <151652@nixpkgs.nixlore.dev>
References: <151652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151652#issuecomment-999356381
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PyPy3.8 fails test earlier, the tests are written for CPython, `withPackages` being broken for PyPy is known issue.
