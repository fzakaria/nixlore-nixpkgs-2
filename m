From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antlr4.runtime.cpp: install CMake config files
Date: Thu, 25 Nov 2021 16:38:28 +0000
Message-ID: <147355.r816177447@nixpkgs.nixlore.dev>
In-Reply-To: <147355@nixpkgs.nixlore.dev>
References: <147355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147355#pullrequestreview-816177447
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is for some reason a noop for `antlr4`. Are you sure the addition is meant to be inside `runtime` attrs?

Couldn't find any cmake files in the build output either.

```
$ fd -L . result
result/bin
result/bin/antlr
result/bin/antlr4
result/bin/grun
result/share
result/share/java
result/share/java/antlr-4.8-complete.jar
```
