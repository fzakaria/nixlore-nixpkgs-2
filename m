From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] log4shell-detector: unstable-2021-12-15 -> unstable-2021-12-16
Date: Thu, 16 Dec 2021 17:50:06 +0000
Message-ID: <150992.c996043661@nixpkgs.nixlore.dev>
In-Reply-To: <150992@nixpkgs.nixlore.dev>
References: <150992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150992#issuecomment-996043661
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get:
```
 % /nix/store/zbpzwp6425jxddz9yai83dvwma0967zm-log4shell-detector-unstable-2021-12-16/bin/log4shell-detector --help
Traceback (most recent call last):
  File "/nix/store/zbpzwp6425jxddz9yai83dvwma0967zm-log4shell-detector-unstable-2021-12-16/bin/.log4shell-detector-wrapped", line 17, in <module>
    import Log4ShellDetector.Log4ShellDetector as Log4ShellDetector
ModuleNotFoundError: No module named 'Log4ShellDetector'
```
