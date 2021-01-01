From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swego: init at 0.7
Date: Fri, 01 Jan 2021 18:15:46 +0000
Message-ID: <108106.c753359868@nixpkgs.nixlore.dev>
In-Reply-To: <108106@nixpkgs.nixlore.dev>
References: <108106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108106#issuecomment-753359868
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 108106` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- swego
```
building
# SimpleHTTPServer-golang/src/controllers
src/controllers/parsingArgs.go:130:4: undefined: PrintEmbeddedFiles
src/controllers/parsingArgs.go:138:4: undefined: PrintEmbeddedFiles
src/controllers/parsingArgs.go:144:4: undefined: PrintEmbeddedFiles
src/controllers/parsingArgs.go:153:2: undefined: PrintEmbeddedFiles
src/controllers/parsingArgs.go:162:2: undefined: PrintEmbeddedFiles
```
