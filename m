From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Revert "python3.pkgs.cryptography: use openssl_1_1"
Date: Thu, 19 Jan 2023 00:07:03 +0000
Message-ID: <211317.c1396260299@nixpkgs.nixlore.dev>
In-Reply-To: <211317@nixpkgs.nixlore.dev>
References: <211317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211317#issuecomment-1396260299
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it broke pyopenssl? Setting to draft until I can check.

Builds fine, but I still worry that it may cause ripples through the package set. I'd like to queue this for the next python-updates run, where we'll have a better overview of the regressions.
