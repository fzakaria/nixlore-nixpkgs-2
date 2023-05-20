From: "MayNiklas" <MayNiklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Bumped Logseq Electron version 20.3.11 -> 23
Date: Sat, 20 May 2023 10:00:18 +0000
Message-ID: <232983.c1555877781@nixpkgs.nixlore.dev>
In-Reply-To: <232983@nixpkgs.nixlore.dev>
References: <232983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232983#issuecomment-1555877781
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since Electron 20 is EOL, the current version won’t build.
This PR fixes the build of the package.

-> it would make sense to also backport this change into the 23.05 release
