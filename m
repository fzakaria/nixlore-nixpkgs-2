From: "x10an14" <x10an14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pass.withExtensions: Bash completion does not work for extensions
Date: Sat, 10 Sep 2022 12:39:38 +0000
Message-ID: <183604.c1242720287@nixpkgs.nixlore.dev>
In-Reply-To: <183604@nixpkgs.nixlore.dev>
References: <183604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183604#issuecomment-1242720287
X-GitHub-Login: x10an14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm this on my system too, both with nixos and home-manager.

> @azahi: The simplest fix would be to rename completion files for extensions so that they would be sourced early. I've managed to do this locally (with home-manager) by sourcing completion for pass-otp before pass like so:

Nice solution! Prettier than mine =) Thanks!

EDIT: My git diff cleaning this up;
![2022-09-10T15:00:34,087646185+02:00](https://user-images.githubusercontent.com/710608/189484547-e74e8ac5-88a4-4410-a62b-f700ab04146e.png)
