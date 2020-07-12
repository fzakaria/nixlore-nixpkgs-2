From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nss: 3.52.1 -> 3.54
Date: Sun, 12 Jul 2020 17:33:50 +0000
Message-ID: <91746.c657252949@nixpkgs.nixlore.dev>
In-Reply-To: <91746@nixpkgs.nixlore.dev>
References: <91746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91746#issuecomment-657252949
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cross gets broken by this PR :disappointed:   I tried usual x86_64 -> armv7l.  First issue with wrong python2 is fixed by switching to `buildPackages.python2`.  After that it won't work due to the build system passing -m64 to the compiler.
