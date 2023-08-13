From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] buildFlutterApplication: Wrap buildDartApplication
Date: Sun, 13 Aug 2023 20:32:11 +0000
Message-ID: <231483.c1676456191@nixpkgs.nixlore.dev>
In-Reply-To: <231483@nixpkgs.nixlore.dev>
References: <231483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231483#issuecomment-1676456191
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hacker1024 sorry, it looks like pkgs/development/tools/misc/dart-sass/default.nix was modified in the meantime

Got this error when trying to update the hash:
```
error: builder for '/nix/store/wbaqr2n2gma3wi67kjgrk4nmcvvw82fy-dart-sass-1.65.1-dart-deps.drv' failed with exit code 69;
       last 9 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/0nqac7i1ylf0bdclnb3fm4ag42sfbsji-source
       > source root is source
       > patching sources
       > updateAutotoolsGnuConfigScriptsPhase
       > configuring
       > installing
       > Resolving dependencies...
       > Got TLS error trying to find package cli_util at https://pub.dev.
       For full logs, run 'nix log /nix/store/wbaqr2n2gma3wi67kjgrk4nmcvvw82fy-dart-sass-1.65.1-dart-deps.drv'.
```
