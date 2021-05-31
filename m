From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grass: GUI fails to launch with "ERROR: wxGUI requires wxPython. No module named wx"
Date: Mon, 31 May 2021 09:56:23 +0000
Message-ID: <93664.c851373970@nixpkgs.nixlore.dev>
In-Reply-To: <93664@nixpkgs.nixlore.dev>
References: <93664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93664#issuecomment-851373970
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Right now even the build fails:
> 
> ```
> 
> [davidak@gaming:~]$ nix run -f channel:nixos-unstable grass -c grass76 --gui
> builder for '/nix/store/hm5704d9v2c0mx5nq5ngpixyyzchq0qr-grass.drv' failed with exit code 2; last 10 log lines:
>   Errors in:
>   /build/source/lib/python/ctypes
>   --
>   In case of errors please change into the directory with error and run 'make'.
>   If you get multiple errors, you need to deal with them in the order they
>   appear in the error log. If you get an error building a library, you will
>   also get errors from anything which uses the library.
>   --
>   Finished compilation: Wed Jan 20 17:39:40 UTC 2021
>   make: *** [Makefile:70: default] Error 1
> [0 built (1 failed), 297 copied (1797.4 MiB), 412.4 MiB DL]
> error: build of '/nix/store/hm5704d9v2c0mx5nq5ngpixyyzchq0qr-grass.drv' failed
> ```

The build no longer fails, but the wxPython persists.
