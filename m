From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsMusl.xterm: build fails
Date: Sat, 18 Feb 2023 22:49:07 +0000
Message-ID: <214842.c1435785863@nixpkgs.nixlore.dev>
In-Reply-To: <214842@nixpkgs.nixlore.dev>
References: <214842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214842#issuecomment-1435785863
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This _can_ be fixed by a `NIX_CFLAGS_COMPILE = "-D_GNU_SOURCE";`, but I'm not sure if we want this?
