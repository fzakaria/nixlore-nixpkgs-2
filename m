From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gradle has poor handling of Java versions
Date: Sun, 03 Apr 2022 09:55:00 +0000
Message-ID: <125819.c1086826170@nixpkgs.nixlore.dev>
In-Reply-To: <125819@nixpkgs.nixlore.dev>
References: <125819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125819#issuecomment-1086826170
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this was resolved with https://github.com/NixOS/nixpkgs/pull/119444

It is now possible to pass `java` (the JDK that Gradle itself should use) and `javaToolchains` (a list of JDKs that should be registered as toolchains). Sane defaults for `java` are used.

I'll go ahead and close this issue, because I believe it is resolved and it is inactive for >6 months.
