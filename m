From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_libreoffice-fresh_7.5.4.1_=E2=86=92_7.6.2?=
Date: Fri, 29 Sep 2023 15:57:29 +0000
Message-ID: <257657.c1741116119@nixpkgs.nixlore.dev>
In-Reply-To: <257657@nixpkgs.nixlore.dev>
References: <257657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257657#issuecomment-1741116119
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report @nadir-yttrium . Why do you build it like that? If you have a checkout of the PR, why not simply run `nix-build -A libreoffice-fresh` or `nix-build -A libreoffice-qt` in the root of Nixpkgs? In any case, indeed there was an evaluation error (different though) that is now fixed, including a few other errors. Still I haven't tested the builds fully, only checked that `configurePhase` of all `libreoffice-*` attributes are not broken.

Also, it's great to report on build issues such as this in [the PR](https://github.com/NixOS/nixpkgs/pull/257853).
