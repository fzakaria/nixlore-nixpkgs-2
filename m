From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neil: Clojure tools not yet in expected location
Date: Sun, 01 Oct 2023 09:52:02 +0000
Message-ID: <258132.c1742026309@nixpkgs.nixlore.dev>
In-Reply-To: <258132@nixpkgs.nixlore.dev>
References: <258132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258132#issuecomment-1742026309
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sg-qwt Looking again to your stacktrace, I think that issue has been fixed in https://github.com/NixOS/nixpkgs/pull/253100, I can run `neil` with `nix run github:NixOS/nixpkgs/nixos-unstable#neil`.

Could you try to update you nixpkgs version? If you can't (or don't want to ), you could override the babashka version, with something like `pkgs.neil.override {babashka = pkgs.babashka-unwrapped;}` see https://nixos.org/manual/nixpkgs/stable/#sec-pkg-override
