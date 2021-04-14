From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frostwire: 6.6.7 -> 6.9.3
Date: Wed, 14 Apr 2021 19:04:21 +0000
Message-ID: <119375.c819761106@nixpkgs.nixlore.dev>
In-Reply-To: <119375@nixpkgs.nixlore.dev>
References: <119375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119375#issuecomment-819761106
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fails to build with 

```
configuring
no configure script, doing nothing
building
Welcome to Gradle 6.8.3!
Here are the highlights of this release:
 - Faster Kotlin DSL script compilation
 - Vendor selection for Java toolchains
 - Convenient execution of tasks in composite builds
 - Consistent dependency resolution
For more details see https://docs.gradle.org/6.8.3/release-notes.html
> Task :compileJava FAILED
FAILURE: Build failed with an exception.
* What went wrong:
Execution failed for task ':compileJava'.
> Could not target platform: 'Java SE 11' using tool chain: 'JDK 8 (1.8)'.
* Try:
Run with --stacktrace option to get the stack trace. Run with --info or --debug option to get more log output. Run with --scan to get full insights.
* Get more help at https://help.gradle.org
BUILD FAILED in 8s
1 actionable task: 1 executed
builder for '/nix/store/c0f5qv3z6z0840j2gvmsg51x3qypb047-frostwire-desktop-6.9.3-build-305-deps.drv' failed with exit code 1
cannot build derivation '/nix/store/msjx1crpl1h8hnp2j584840zick4z0ld-frostwire-desktop-6.9.3-build-305.drv': 1 dependencies couldn't be built
error: build of '/nix/store/msjx1crpl1h8hnp2j584840zick4z0ld-frostwire-desktop-6.9.3-build-305.drv' failed
```
