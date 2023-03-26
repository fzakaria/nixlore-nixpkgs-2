From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/82] haskellPackages: update stackage and hackage
Date: Sun, 26 Mar 2023 07:17:45 +0000
Message-ID: <220972.c1484017192@nixpkgs.nixlore.dev>
In-Reply-To: <220972@nixpkgs.nixlore.dev>
References: <220972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220972#issuecomment-1484017192
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`.ffmpeg-light` will [break](https://hydra.nixos.org/log/fss5nzjklc08iz7759ha8bffq2vlmc6j-ffmpeg-light-0.14.1.drv) when the default ffmpeg moves from 4 to 5 (with PR #221461).  I assume that at least the initial step would be to just pin it to `ffmpeg_4`, but I don't know how to do that correctly, so perhaps you can do it?  (e.g. here)
