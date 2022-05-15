From: "NANASHI0X74" <NANASHI0X74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Flutter: 2.10.1->3.0.4
Date: Sun, 15 May 2022 21:52:10 +0000
Message-ID: <173200.c1127055294@nixpkgs.nixlore.dev>
In-Reply-To: <173200@nixpkgs.nixlore.dev>
References: <173200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173200#issuecomment-1127055294
X-GitHub-Login: NANASHI0X74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't quite got it to work yet, when invoking flutter run I get this error:
```

Oops; flutter has exited unexpectedly: "ProcessException: Failed to find "/home/nanashi/.cache/flutter/dart-sdk/bin/dart" in the search path.
  Command: /home/nanashi/.cache/flutter/dart-sdk/bin/dart ".
Failed to find the latest git commit date: VersionCheckError: Command exited with code 128: git -c log.showSignature=false log -n 1 --pretty=format:%ad --date=iso
Standard out: 
Standard error: fatal: unsafe repository ('/nix/store/laky6zjwmm1imzdhr0rfb4m39zxwp40p-flutter-3.0.0-unwrapped' is owned by someone else)
To add an exception for this directory, call:

        git config --global --add safe.directory /nix/store/laky6zjwmm1imzdhr0rfb4m39zxwp40p-flutter-3.0.0-unwrapped

Returning 1970-01-01 01:00:00.000 instead.
Building Linux application...                                           
A crash report has been written to /home/nanashi/Documents/projects/nixpkgs/test/flutter_01.log.
```

Maybe someone knows how this can be solved? 😅
