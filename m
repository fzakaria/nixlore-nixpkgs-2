From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs:octaveFull: darwin fixes
Date: Sun, 25 Jul 2021 21:03:06 +0000
Message-ID: <131379.c886257303@nixpkgs.nixlore.dev>
In-Reply-To: <131379@nixpkgs.nixlore.dev>
References: <131379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131379#issuecomment-886257303
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @graham33 .  I was just wondeirng what version of clang you are using to build portaudio?  Specifically, 2b8523fd7e4252455e3596b93a990a7ea6f76ef5 broke the build of portaudio on arm64 darwin.  I've tried to build with both `clang_11` and `clang_12`.  Maybe this is a flag that's only supported on arm64 darwin?
