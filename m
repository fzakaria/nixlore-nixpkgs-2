From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] emscripten: 2.0.10 -> 2.0.26
Date: Tue, 10 Aug 2021 09:53:50 +0000
Message-ID: <133217.c895892758@nixpkgs.nixlore.dev>
In-Reply-To: <133217@nixpkgs.nixlore.dev>
References: <133217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133217#issuecomment-895892758
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah yes of course: `nixpkgs-review` will build all packages that were changed by the PR. Please try this instead:

```
$ nix build -f https://github.com/yu-re-ka/nixpkgs/archive/feature/emscripten-2-0-26.tar.gz emscriptenPackages.zlib
```
