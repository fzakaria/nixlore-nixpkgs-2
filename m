From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk17: Remove default java.library.path
Date: Fri, 29 Jul 2022 19:15:41 +0000
Message-ID: <183760.c1199870288@nixpkgs.nixlore.dev>
In-Reply-To: <183760@nixpkgs.nixlore.dev>
References: <183760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183760#issuecomment-1199870288
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM if this near identical to the patch I had made. Have you built and run the JVM?

Yes I did:

```
 asbachb@nixos-t14s  ~/dev/src/nix/nixpkgs   openjdk17-remove-lib-folders  result/bin/./java -version
Picked up _JAVA_OPTIONS: -Dawt.useSystemAAFontSettings=on
openjdk version "17.0.3" 2022-04-19
OpenJDK Runtime Environment (build 17.0.3+7-nixos)
OpenJDK 64-Bit Server VM (build 17.0.3+7-nixos, mixed mode, sharing)
```
