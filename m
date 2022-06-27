From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.urllib3: remove pyopenssl as it is no longer recommended
Date: Mon, 27 Jun 2022 01:35:50 +0000
Message-ID: <179159.c1166724572@nixpkgs.nixlore.dev>
In-Reply-To: <179159@nixpkgs.nixlore.dev>
References: <179159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179159#issuecomment-1166724572
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should also remove `cryptography` and `idna`, as https://urllib3.readthedocs.io/en/stable/reference/contrib/pyopenssl.html say they are dependancies of `pyopenssl`.

I'm not sure about `certifi` though.
