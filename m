From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfssl: 5.4.0 -> 5.5.0
Date: Sun, 18 Sep 2022 01:37:20 +0000
Message-ID: <191628.c1250171749@nixpkgs.nixlore.dev>
In-Reply-To: <191628@nixpkgs.nixlore.dev>
References: <191628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191628#issuecomment-1250171749
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build pkgsMusl.wolfssl

Previously passed, would be a pity to regress.

Edit: is it `./scripts/ocsp-stapling2.test: line 235: nc: command not found` that might be the issue?
