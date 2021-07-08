From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: disable no-semantic-interposition on darwin
Date: Thu, 08 Jul 2021 19:47:01 +0000
Message-ID: <129669.c876699156@nixpkgs.nixlore.dev>
In-Reply-To: <129669@nixpkgs.nixlore.dev>
References: <129669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129669#issuecomment-876699156
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`-fno-semantic-interposition` is available from clang 10 onwards. We are looking to use clang 11 as the default on all platforms in the near future (<https://github.com/NixOS/nixpkgs/pull/126411>), so we'll be able to reenable this on darwin hopefully soon. Ideally we would do a version check on that conditional, so it could work on aarch64-darwin already today.
