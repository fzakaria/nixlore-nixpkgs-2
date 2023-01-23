From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] miriway: init at unstable-2022-12-18
Date: Mon, 23 Jan 2023 02:17:22 +0000
Message-ID: <212199.c1399698140@nixpkgs.nixlore.dev>
In-Reply-To: <212199@nixpkgs.nixlore.dev>
References: <212199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212199#issuecomment-1399698140
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Cacheable portion of option doc build failed.
> Usually this means that an option attribute that ends up in documentation (eg `default` or `description`) depends on the restricted module arguments `config` or `pkgs`.

Hmm, that's good to know. Guess I'll adjust that part of the module so it doesn't refer to `pkgs` things anymore.
