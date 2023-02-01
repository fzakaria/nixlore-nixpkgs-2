From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] briar-desktop: 0.3.1-beta -> 0.4.0-beta
Date: Wed, 01 Feb 2023 04:00:35 +0000
Message-ID: <213878.c1411428724@nixpkgs.nixlore.dev>
In-Reply-To: <213878@nixpkgs.nixlore.dev>
References: <213878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213878#issuecomment-1411428724
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failed to launch on aarch64-linux. Should the package be marked as x86_64-linux-only?
```
$ result/bin/briar-desktop
04:59:35.264 [main] INFO  org.briarproject.briar.desktop.Main - This is briar-desktop version 0.4.0-beta
04:59:35.267 [main] INFO  org.briarproject.briar.desktop.Main - Build info:
04:59:35.268 [main] INFO  org.briarproject.briar.desktop.Main -   Git hash 1a1028b6afd2567daee5d04cd116ac58036ab49d
04:59:35.269 [main] INFO  org.briarproject.briar.desktop.Main -   Commit time 2023-01-31 15:23:23
04:59:35.270 [main] INFO  org.briarproject.briar.desktop.Main -   Tag 0.4.0-beta
04:59:35.906 [main] WARN  org.briarproject.briar.desktop.Main - Uncaught exception in thread main
java.lang.ExceptionInInitializerError: null
        at ...
Caused by: org.jetbrains.skiko.LibraryLoadException: Cannot find libskiko-linux-arm64.so.sha256, proper native dependency missing.
        at org.jetbrains.skiko.Library.findAndLoad(Library.kt:105)
        at org.jetbrains.skiko.Library.load(Library.kt:59)
        at org.jetbrains.skiko.SkiaLayer.<clinit>(SkiaLayer.awt.kt:28)
        ... 32 common frames omitted
```
