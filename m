From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: logrotate fails to finalize on riscv64 build
Date: Sat, 16 Apr 2022 00:49:40 +0000
Message-ID: <168829.c1100488934@nixpkgs.nixlore.dev>
In-Reply-To: <168829@nixpkgs.nixlore.dev>
References: <168829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168829#issuecomment-1100488934
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like disabling ``checkConfig`` works for my problem, however keeping this open as I'm pretty sure this should be working even when cross-compiling.
