From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: packaging request: ocrodjvu
Date: Fri, 13 May 2022 15:52:05 +0000
Message-ID: <172298.c1126200081@nixpkgs.nixlore.dev>
In-Reply-To: <172298@nixpkgs.nixlore.dev>
References: <172298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172298#issuecomment-1126200081
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looked into it:
- The package itself is a Python script that does not support Python 3
- It relies on an as-of-yet unpackaged module from the same author. This one is also compatible with Python 3.

I don't think we want more Python 2 stuff now so I will put it in NUR.
