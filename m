From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librsvg: 2.56.2 -> 2.56.3
Date: Wed, 02 Aug 2023 23:16:46 +0000
Message-ID: <246763.r1559959017@nixpkgs.nixlore.dev>
In-Reply-To: <246763@nixpkgs.nixlore.dev>
References: <246763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246763#pullrequestreview-1559959017
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built `gegl`, `imlib2`, `ffmpeg.override { withSvg = true; }`, `ffmpeg_6.override { withSvg = true; }`, `englightenment.efl`, `xfce.xfwm4`, `vips`, `imagemagick`, `gimp` on nixos x86_64. Built `gegl`, `imlib2`, `vips`, `imagemagick`, `gimp`, `ffmpeg.override { withSvg = true; }`, `ffmpeg_6.override { withSvg = true; }` on macos 10.15

Built on aarch64-linux.

(cherry-picked to master for testing)

Reviewed-by: risicle <risicle@users.noreply.github.com>
