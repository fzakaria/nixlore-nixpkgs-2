From: "NANASHI0X74" <NANASHI0X74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter 2.0.3 -> 2.2.1
Date: Fri, 04 Jun 2021 08:28:29 +0000
Message-ID: <125488.rc645390305@nixpkgs.nixlore.dev>
In-Reply-To: <125488.rc644984936@nixpkgs.nixlore.dev>
References: <125488@nixpkgs.nixlore.dev> <125488.rc644984936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125488#discussion_r645390305
X-GitHub-Login: NANASHI0X74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/patches/move-cache.patch b/pkgs/development/compilers/flutter/patches/move-cache.patch
> @@ -43,16 +43,16 @@ index 11e3bf3e11..39d6fae0d1 100644
>  +    }
>  +
>       final File lockFile =
> --      _fileSystem.file(_fileSystem.path.join(flutterRoot, 'bin', 'cache', 'lockfile'));
> +-      _fileSystem.file(_fileSystem.path.join(flutterRoot!, 'bin', 'cache', 'lockfile'));
>  +      _fileSystem.file(_fileSystem.path.join(globals.fsUtils.homeDirPath, '.cache', 'flutter', 'lockfile'));

I'll build and test the binaries before I mark the PR ready for review, I think I'd probably notice any mistakes then, right?
