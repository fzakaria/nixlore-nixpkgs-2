From: "tscholak" <tscholak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: 3.4.1 -> 3.6.0
Date: Mon, 23 Nov 2020 20:33:39 +0000
Message-ID: <101628.c732410658@nixpkgs.nixlore.dev>
In-Reply-To: <101628@nixpkgs.nixlore.dev>
References: <101628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101628#issuecomment-732410658
X-GitHub-Login: tscholak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

btw, here's the error I'm currently stuck with (on macOS, linux x86-64 works fine):
```
building
yarn install v1.22.10
[1/5] 🔍  Validating package.json...
[2/5] 🔍  Resolving packages...
[3/5] 🚚  Fetching packages...
error Can't make a request in offline mode ("https://registry.yarnpkg.com/bytes/-/bytes-3.1.0.tgz")
info Visit https://yarnpkg.com/en/docs/cli/install for documentation about this command.
builder for '/nix/store/3g7khm0qwzwki0jzz6l98rln73idjvwl-code-server-3.7.2.drv' failed with exit code 1
error: build of '/nix/store/3g7khm0qwzwki0jzz6l98rln73idjvwl-code-server-3.7.2.drv' failed
```
