From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texinfo: Depend on gettext on Darwin
Date: Mon, 07 Sep 2020 16:57:51 +0000
Message-ID: <97289.c688437426@nixpkgs.nixlore.dev>
In-Reply-To: <97289@nixpkgs.nixlore.dev>
References: <97289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97289#issuecomment-688437426
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, I had a `texinfo` 6.7 + `gettext` change in a local tree (along with the build artifacts), double checked and `nix-build -A stdenv` and `nix-build -A texinfo` succeed on this branch.

Just let me know if there are any further changes to test.
