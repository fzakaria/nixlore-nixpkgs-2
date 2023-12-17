From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: mojo
Date: Sun, 17 Dec 2023 21:51:03 +0000
Message-ID: <257274.c1859294907@nixpkgs.nixlore.dev>
In-Reply-To: <257274@nixpkgs.nixlore.dev>
References: <257274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257274#issuecomment-1859294907
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately this is not enough because the repo does not include the SDK download. 

Furthermore, you need an account to download it and this account must only be used by one person (written in their terms), thus making it infeasible to create a nix package in its current state. That is, of course, if I haven't missed something. Let me know if there is some important details I'm missing.

I would suggest creating a derivation for personal use outside nixpkgs until or if it becomes adoptable.
