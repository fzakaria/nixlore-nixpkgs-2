From: "gotlougit" <gotlougit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wrap mold inside script so dynamic linking works
Date: Wed, 12 Jul 2023 15:11:59 +0000
Message-ID: <242816.c1632726346@nixpkgs.nixlore.dev>
In-Reply-To: <242816@nixpkgs.nixlore.dev>
References: <242816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242816#issuecomment-1632726346
X-GitHub-Login: gotlougit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tried simply replacing the `ld` executable with `mold` in the `ld` wrapper script, but it didn't seem to work. I am not very familiar with how this script works or what I am missing

For more information, see https://matklad.github.io/2022/03/14/rpath-or-why-lld-doesnt-work-on-nixos.html
