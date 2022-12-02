From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: fix cross-compilation on riscv
Date: Fri, 02 Dec 2022 14:58:45 +0000
Message-ID: <204118.c1335372939@nixpkgs.nixlore.dev>
In-Reply-To: <204118@nixpkgs.nixlore.dev>
References: <204118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204118#issuecomment-1335372939
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`x265` is broken due to its building system poorly detecting the target platform. I do have a hack fixing its compilation on riscv: https://github.com/NickCao/nixpkgs/commit/50afa39483307c321eb3778a7bdd169e78e736b2
