From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jami-*: 20221031.1308.130cc26 -> 20221220.0956.79e1207
Date: Mon, 16 Jan 2023 01:09:29 +0000
Message-ID: <207806.r1249410342@nixpkgs.nixlore.dev>
In-Reply-To: <207806@nixpkgs.nixlore.dev>
References: <207806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207806#pullrequestreview-1249410342
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ffmpeg-jami` currently fails to build with "ERROR: sdl2 requested but not found": https://hydra.nixos.org/build/205624553/nixlog/1

This has been fixed in ffmpeg-5.0.2. Please consider updating it. You can cherry-pick it from https://github.com/panicgh/nixpkgs/commit/f4be429bd91745f99ce623d16c877f4846f2756a if you want.
(Diff between 5.0.1 and 5.0.2 with the fix: https://git.ffmpeg.org/gitweb/ffmpeg.git/commitdiff/2f428de9ebdcd0770de37d874871b25325aebd73?hp=9687cae2b468e09e35df4cea92cc2e6a0e6c93b3#patch4)
