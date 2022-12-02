From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: fix cross-compilation on riscv
Date: Fri, 02 Dec 2022 15:04:45 +0000
Message-ID: <204118.c1335382735@nixpkgs.nixlore.dev>
In-Reply-To: <204118@nixpkgs.nixlore.dev>
References: <204118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204118#issuecomment-1335382735
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `x265` is broken due to its building system poorly detecting the target platform. I do have a hack fixing its compilation on riscv: [NickCao@50afa39](https://github.com/NickCao/nixpkgs/commit/50afa39483307c321eb3778a7bdd169e78e736b2)

Do you prefer to have this hack instead in nixpkgs? ffmpeg is blocking quite a few of other packages.
