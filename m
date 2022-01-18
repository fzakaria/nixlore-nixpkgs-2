From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ttfautohint fails to build on macOS
Date: Tue, 18 Jan 2022 13:35:17 +0000
Message-ID: <155415.c1015418297@nixpkgs.nixlore.dev>
In-Reply-To: <155415@nixpkgs.nixlore.dev>
References: <155415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155415#issuecomment-1015418297
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like `iosevka` hasn't built for a while on darwin Hydra:
https://hydra.nixos.org/job/nixpkgs/trunk/iosevka.x86_64-darwin
because the build is too quiet.

Perhaps, `iosevka-bin` would work for you?
