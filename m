From: "paperdigits" <paperdigits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: darktable LLVM Clang C and C++ compiler version 11.1.0 is too old and is unsupported.
Date: Thu, 03 Aug 2023 17:24:28 +0000
Message-ID: <246964.c1664359303@nixpkgs.nixlore.dev>
In-Reply-To: <246964@nixpkgs.nixlore.dev>
References: <246964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246964#issuecomment-1664359303
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Clone nixpkgs, locate the darktable drv, modify the clang version, then use nix build to try and build it.

On August 3, 2023 10:17:32 AM PDT, Howard Do ***@***.***> wrote:
>How can I do that? My MacBook clang version is already 14, but it only uses 11 while running this, I don't know much about home-manager.
>```console
>❯ clang --version
>Apple clang version 14.0.3 (clang-1403.0.22.14.1)
>Target: x86_64-apple-darwin22.5.0
>Thread model: posix
>InstalledDir: /Library/Developer/CommandLineTools/usr/bin
>```
>here's [my config](https://github.com/howarddo2208/nixfiles)
>
>-- 
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/issues/246964#issuecomment-1664350366
>You are receiving this because you were mentioned.
>
>Message ID: ***@***.***>
