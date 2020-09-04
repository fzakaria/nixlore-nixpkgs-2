From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.system76, system76-acpi, system76-io: init at 1.0.x
Date: Fri, 04 Sep 2020 01:55:46 +0000
Message-ID: <96514.c686853822@nixpkgs.nixlore.dev>
In-Reply-To: <96514@nixpkgs.nixlore.dev>
References: <96514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96514#issuecomment-686853822
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I've applied all of your suggestions, thanks for the feedback.  I did some other clean-up and edits for consistency with other module expressions too:

- Removed unused `fetchpatch` argument, seemingly unnecessary `dontPatchELF = true`, and the unnecessary `kernel` variable.
- Added the kernel version to the package name after its version.

> BSD-3 and MIT is compatible. We only need MIT/BSD-3 for nix expressions the patches itself can have a different license.

Yes, just talking about the expressions.  I wasn't sure if BSD-3 work could be included in MIT work, since that requires removing the advertising clause.
