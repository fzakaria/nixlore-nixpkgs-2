From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GnuPG: Tools in $out/libexec inaccessible
Date: Wed, 13 Jul 2022 22:10:56 +0000
Message-ID: <181315.c1183730777@nixpkgs.nixlore.dev>
In-Reply-To: <181315@nixpkgs.nixlore.dev>
References: <181315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181315#issuecomment-1183730777
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `libexec` is not supposed to be in the `PATH`. Those should be internal to `gnupg` tools. Do you know other distributions that make it available in the `PATH`?
