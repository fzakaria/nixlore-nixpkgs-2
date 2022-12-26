From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbedtls: fix static builds
Date: Mon, 26 Dec 2022 21:39:25 +0000
Message-ID: <207805.c1365475891@nixpkgs.nixlore.dev>
In-Reply-To: <207805@nixpkgs.nixlore.dev>
References: <207805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207805#issuecomment-1365475891
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed working with `nix build "github:markpash/nixpkgs/mbedtls/fix-static#pkgsStatic.mbedtls" && ./result/bin/selftest`.
