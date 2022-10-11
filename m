From: "hmih" <hmih@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Racket 8.6 broken on aarch64-darwin
Date: Tue, 11 Oct 2022 09:17:44 +0000
Message-ID: <195086.c1274381222@nixpkgs.nixlore.dev>
In-Reply-To: <195086@nixpkgs.nixlore.dev>
References: <195086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195086#issuecomment-1274381222
X-GitHub-Login: hmih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Additionally, I am on previous macOS release. Is this an upstream regression in racket itself related to os update?

Possibly. I am on version 12.6 and the homebrew  `minimal-racket` package works well. Also, as you see in the log, the failure happens right after `compiler/cm:   finish-compile: /private/tmp/nix-build-racket-minimal-8.6.drv-0/racket-8.6/src/mac/codesign.rkt`, and in the [repo](https://github.com/NixOS/nixpkgs/tree/master/pkgs/development/interpreters/racket) there is a codesign patch. Maybe it's out of date.
