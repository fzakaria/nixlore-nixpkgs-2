From: "harry75369" <harry75369@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clang fails to build a shared library with atomics on linux
Date: Fri, 15 Sep 2023 10:03:51 +0000
Message-ID: <91285.c1721013302@nixpkgs.nixlore.dev>
In-Reply-To: <91285@nixpkgs.nixlore.dev>
References: <91285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91285#issuecomment-1721013302
X-GitHub-Login: harry75369
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some digging, I found that the incorrect path was fixed in 
https://github.com/NixOS/nixpkgs/blame/1976d434c41be158c0d820e7f83c3ce6af72ddb4/pkgs/build-support/cc-wrapper/default.nix#L379 
last year, against the stable 23.05 version 
https://github.com/NixOS/nixpkgs/blame/23.05/pkgs/build-support/cc-wrapper/default.nix#L343

Maybe using the latest nixpkgs commit will fix the problem.
