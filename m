From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: switch default from gcc10 to gcc11
Date: Tue, 24 May 2022 15:11:29 +0000
Message-ID: <174282.c1136056355@nixpkgs.nixlore.dev>
In-Reply-To: <174282@nixpkgs.nixlore.dev>
References: <174282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174282#issuecomment-1136056355
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The platforms that changed version would be ARM and i686 (need testing)

I tested x86_64 linux and had to rebuild a couple hundred or so packages and stdenv.

Would appreciate testing on other platforms like aarch64-linux (gcc9), x86_64-darwin, aarch64-darwin, riscv-linux, etc.
