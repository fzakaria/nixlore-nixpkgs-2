From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg{,_{4,5}}-headless: init
Date: Sun, 16 Oct 2022 12:22:12 +0000
Message-ID: <196263.c1279959027@nixpkgs.nixlore.dev>
In-Reply-To: <196263@nixpkgs.nixlore.dev>
References: <196263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196263#issuecomment-1279959027
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- paperless
- paperless-ng

  9 packages built:

- ffmpeg-minimal
- ffmpeg_5-minimal
- gscan2pdf
- navidrome
- ocrmypdf (python310Packages.ocrmypdf)
- paperless-ngx
- pdfsandwich
- python39Packages.ocrmypdf
- unpaper

Slight oddity - `paperless` and `paperless-ng` fail, but they're just aliases to `paperless-ngx`, which succeeded?
