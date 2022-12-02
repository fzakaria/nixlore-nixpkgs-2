From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: fix cross-compilation on riscv
Date: Fri, 02 Dec 2022 15:06:00 +0000
Message-ID: <204118.c1335384087@nixpkgs.nixlore.dev>
In-Reply-To: <204118@nixpkgs.nixlore.dev>
References: <204118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204118#issuecomment-1335384087
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This hack would unblock all packages depending on x265 as well as ffmpeg, thus I would consider it a better fix.
