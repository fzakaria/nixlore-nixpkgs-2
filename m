From: "wohanley" <wohanley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: goimapnotify: sh not found in $PATH when retrieving password
Date: Wed, 03 Feb 2021 02:14:39 +0000
Message-ID: <111688.c772158281@nixpkgs.nixlore.dev>
In-Reply-To: <111688@nixpkgs.nixlore.dev>
References: <111688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111688#issuecomment-772158281
X-GitHub-Login: wohanley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patching Nix packages is not something I know a lot about, and I'm struggling with the documentation... it seems like there are a few options here:
1. patch the source
2. patch the binary
3. wrap the binary, ensuring a usable `sh` is added to `PATH`

I don't know which one is the right choice. @collares or @duairc, if either of you can enlighten me, that would be great, although I will keep digging on my own. Alternatively, if either of you knows how to solve this problem and that would be faster than explaining it to me, don't let me hold you up :)
