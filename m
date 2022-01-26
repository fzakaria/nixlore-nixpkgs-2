From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nixos-21.11:_perlPackages.ImageMagick_fails_to_build_(Shutt?= =?utf-8?q?er=E2=80=99s_dependency)?=
Date: Wed, 26 Jan 2022 20:27:15 +0000
Message-ID: <156826.c1022574612@nixpkgs.nixlore.dev>
In-Reply-To: <156826@nixpkgs.nixlore.dev>
References: <156826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156826#issuecomment-1022574612
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisected to this commit: https://github.com/NixOS/nixpkgs/commit/918dbfa0c646cd1d8d504919110ce374e0d109ef
ping @oxzi @erictapen 

The break is due to the version bump, not due to the change to GH for the sources.
Edit: The version bump on ImageMagick breaks the build of perlPackages.ImageMagick, but the issue is not related to fontconfig (these warnings also appear with older builds).
