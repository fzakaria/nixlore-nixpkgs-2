From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] PHP extension scrypt: init at 2.0.1
Date: Wed, 05 Jul 2023 13:29:24 +0000
Message-ID: <241689.rc1253112999@nixpkgs.nixlore.dev>
In-Reply-To: <241689.patch.3d06106b521e@nixpkgs.nixlore.dev>
References: <241689@nixpkgs.nixlore.dev> <241689.patch.3d06106b521e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241689#discussion_r1253112999
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/scrypt/default.nix b/pkgs/development/php-packages/scrypt/default.nix

Looking at the source code, I am not sure I like this. While script appears to be a [good algorithm](https://www.authelia.com/reference/guides/passwords/#algorithm-choice), the [crypto implementation](https://github.com/DomBlack/php-scrypt/tree/master/crypto) is copied from https://github.com/Tarsnap/tarsnap/commits/master/lib/crypto and have not received any of the fixes from the last ten years.
