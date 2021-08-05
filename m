From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.pyunbound: 1.9.3 -> 1.13.1 and fix build
Date: Thu, 05 Aug 2021 22:23:21 +0000
Message-ID: <132811.c893860047@nixpkgs.nixlore.dev>
In-Reply-To: <132811@nixpkgs.nixlore.dev>
References: <132811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132811#issuecomment-893860047
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No - it works magically on macos because library paths work differently there.

More to the point patchelf will never work on macos simply because macos uses mach-o binaries, not ELF.
