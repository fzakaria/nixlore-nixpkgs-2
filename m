From: "tanshihaj" <tanshihaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `cc <file> -o /dev/null` fails on aarch64-darwin
Date: Tue, 17 May 2022 20:56:29 +0000
Message-ID: <154203.c1129309546@nixpkgs.nixlore.dev>
In-Reply-To: <154203@nixpkgs.nixlore.dev>
References: <154203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154203#issuecomment-1129309546
X-GitHub-Login: tanshihaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe for now we can just wrap this hook https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/darwin-packages.nix#L123-L124 with `if [ "$linkerOutput" != "/dev/null" ]; then ...; fi` ?
