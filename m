From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dolibarr: init at 15.0.3, nixos/dolibarr: init
Date: Sun, 04 Sep 2022 00:01:42 +0000
Message-ID: <189635.c1236216032@nixpkgs.nixlore.dev>
In-Reply-To: <189635@nixpkgs.nixlore.dev>
References: <189635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189635#issuecomment-1236216032
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [This](https://github.com/NixOS/nixpkgs/commit/5616c89c58db1ddf33659fbd564a2690a5e6ae5e) should do it.
> 
> * apparently the installer requires that `conf.php` exists, even if empty... man_shrugging
> * `dolibarr-config.service` should have always been a `oneshot`
> * we don't need to run `dolibarr-config.service` explicitly, though it might be a good idea to run it once more at the end of this test

Trying it now.
