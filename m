From: "tripleo1" <tripleo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fernflower
Date: Tue, 03 Jan 2023 14:18:00 +0000
Message-ID: <208672.c1369820370@nixpkgs.nixlore.dev>
In-Reply-To: <208672@nixpkgs.nixlore.dev>
References: <208672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208672#issuecomment-1369820370
X-GitHub-Login: tripleo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/totoroot/nixpkgs/blob/init/fernflower-unstable-2022-12-30/pkgs/tools/security/fernflower/default.nix

Why is this not in development/java/<something> ??
```sh
$ JAVA_HOME=~/.jdks/semeru-17.0.5/ ./gradlew jar

BUILD SUCCESSFUL in 27s
2 actionable tasks: 2 executed
```
```sh
JAVA_HOME=~/.jdks/semeru-17.0.5/ ./gradlew jar
```
I think it needs Java 17 to compile, failed with 11.  Also is gradle a supported build system?
