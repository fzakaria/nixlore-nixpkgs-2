From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Default java.library.path not removed for jdk20
Date: Wed, 13 Nov 2024 07:01:18 +0000
Message-ID: <247551.c2472641788@nixpkgs.nixlore.dev>
In-Reply-To: <247551@nixpkgs.nixlore.dev>
References: <247551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247551#issuecomment-2472641788
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While jdk20 no longer exists in Nixpkgs, I suspect this still applies to JDKs beyond jdk20.

Related code:
https://github.com/NixOS/nixpkgs/blob/e92d5eb3085079eb92d8a2c6981205827512b497/pkgs/development/compilers/openjdk/generic.nix#L187-L196
