From: "ericdallo" <ericdallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter 2.0.3 -> 2.2.1
Date: Thu, 03 Jun 2021 17:17:08 +0000
Message-ID: <125488.rc644984936@nixpkgs.nixlore.dev>
In-Reply-To: <125488.patch.d05d2113bbd3@nixpkgs.nixlore.dev>
References: <125488@nixpkgs.nixlore.dev> <125488.patch.d05d2113bbd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125488#discussion_r644984936
X-GitHub-Login: ericdallo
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

I think this  `globals` import is missing
