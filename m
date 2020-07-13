From: "dguibert" <dguibert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: set explicit --enable-libass
Date: Mon, 13 Jul 2020 19:38:32 +0000
Message-ID: <92839.c657752332@nixpkgs.nixlore.dev>
In-Reply-To: <92839@nixpkgs.nixlore.dev>
References: <92839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92839#issuecomment-657752332
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes `ffmpeg-full` could be used.

But `libass` is already a dependency of `ffmpeg` but without this patch, it can't draw subtitles on top of input videos using the libass library.
