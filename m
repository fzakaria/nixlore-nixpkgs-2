From: "oyren" <oyren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Moneyplex is Out-of-date and Links are broken
Date: Sat, 24 Apr 2021 13:42:06 +0000
Message-ID: <119349.c826095015@nixpkgs.nixlore.dev>
In-Reply-To: <119349@nixpkgs.nixlore.dev>
References: <119349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119349#issuecomment-826095015
X-GitHub-Login: oyren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It will then probably have to be removed, unfortunately, as my knowledge is not sufficient to fix the package. I had already looked at it, but the new installer of Moneyplex is GUI based. There should be a console mode and silent mode, but these do not work for me even under Kubuntu.
``` console
$ ./moneyplex_setup64 --help
Usage: moneyplex_setup64 [options ...]

Available Options:
  --help           display this information
  --mode [ARG]     set the mode to run the installer in
                   Available values: console, default, silent or standard
  --prefix [ARG]   set the installation directory
  --temp [ARG]     set the temporary directory used by this program
  --version        display installer version information
```

``` console
$ ./moneyplex_setup64 --mode console
```

I also tried a few other combinations with ", ' etc., but nothing happens. Does nixpkgs support using GUI installer in any way?

I will write a mail to the developer today.
