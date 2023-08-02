From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg-headless: backport binutils-2.41 fix
Date: Wed, 02 Aug 2023 14:39:36 +0000
Message-ID: <246630.c1662336579@nixpkgs.nixlore.dev>
In-Reply-To: <246630@nixpkgs.nixlore.dev>
References: <246630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246630#issuecomment-1662336579
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you built all ffmpeg versions we currently ship?

I tried these (all with `ffmpeg` prefix), all build successfully: `ffmpeg ffmpeg_5-full ffmpegthumbnailer ffmpeg-full ffmpeg_4 ffmpeg_5-headless ffmpegthumbs ffmpeg-headless ffmpeg_4-full ffmpeg_6 ffmpeg-normalize ffmpeg_4-headless ffmpeg_6-full ffmpeg_5 ffmpeg_6-headless`

> Could you publish your binutils PR (as draft if necessary) so that I can test this change?

Sure! Done as: https://github.com/NixOS/nixpkgs/pull/246797
