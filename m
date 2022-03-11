From: "dwf" <dwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodejs doesn't cross-compile to non-executable hostPlatform
Date: Fri, 11 Mar 2022 14:54:08 +0000
Message-ID: <142651.c1065186627@nixpkgs.nixlore.dev>
In-Reply-To: <142651@nixpkgs.nixlore.dev>
References: <142651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142651#issuecomment-1065186627
X-GitHub-Login: dwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The workaround I found is to replace `pkgsCross` with `pkgsi686Linux.pkgsCross`, so that you use x86-32 as the build platform. Not ideal as it requires installing a whole heck of a lot of 32-bit dependencies, but it's a testament to Nix that it works at all.
