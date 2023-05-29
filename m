From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] svt-av1: 1.4.1 -> 1.5.0
Date: Mon, 29 May 2023 10:43:59 +0000
Message-ID: <229074.c1566947622@nixpkgs.nixlore.dev>
In-Reply-To: <229074@nixpkgs.nixlore.dev>
References: <229074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229074#issuecomment-1566947622
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`handbrake` [now fails](https://hydra.nixos.org/build/221621955/nixlog/3/tail) due to collisions in ffmpeg patch sets.  /cc maintainers: @Anton-Latukha, @wmertens

Trying to combine the patch sets and basing on a bit different version of ffmpeg &ndash; that's a rather fragile approach in general.
