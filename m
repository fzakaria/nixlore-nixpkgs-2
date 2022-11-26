From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gremlin: use openjdk17
Date: Sat, 26 Nov 2022 09:21:30 +0000
Message-ID: <202903.c1328012581@nixpkgs.nixlore.dev>
In-Reply-To: <202903@nixpkgs.nixlore.dev>
References: <202903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202903#issuecomment-1328012581
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, gremlin doesn't support java 17:

> gremlin Console and Gremlin Server are compatible with Java 8/11. 

src: https://tinkerpop.apache.org/download.html

And Gremlin from this PR results in:
```
Exception in thread "main" BUG! exception in phase 'semantic analysis' in source unit 'Script1.groovy' Unsupported class file major version 61
```
