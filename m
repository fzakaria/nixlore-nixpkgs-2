From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php81Packages.php-parallel-lint: fix the build
Date: Thu, 12 May 2022 12:06:09 +0000
Message-ID: <172681.c1124909294@nixpkgs.nixlore.dev>
In-Reply-To: <172681@nixpkgs.nixlore.dev>
References: <172681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172681#issuecomment-1124909294
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would give my +1 if you add the missing hooks in the `installPhase`: `runHook preInstall` and `runHook postInstall`, for both packages.

I might be missing something but it looks like the hooks are already there:

https://github.com/NixOS/nixpkgs/blob/74240cf1762616aa7090840fc7df8e0bfcabade8/pkgs/development/php-packages/box/default.nix#L19
https://github.com/NixOS/nixpkgs/blob/74240cf1762616aa7090840fc7df8e0bfcabade8/pkgs/development/php-packages/php-parallel-lint/default.nix#L30

You added them in https://github.com/NixOS/nixpkgs/commit/40195e1c4e85d6eb1fc4fc14e424e16e4a89de7e
