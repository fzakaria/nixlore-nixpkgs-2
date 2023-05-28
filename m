From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.pydantic: 1.10.7 -> 1.10.8
Date: Sun, 28 May 2023 21:25:49 +0000
Message-ID: <234512.c1566269845@nixpkgs.nixlore.dev>
In-Reply-To: <234512@nixpkgs.nixlore.dev>
References: <234512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234512#issuecomment-1566269845
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@natsukium you are right

```
error: builder for '/nix/store/ysizhxlfi43mgjmv7wmcaplskkbh81sr-python3.11-pydantic-1.10.8.drv' failed with exit code 2;
       last 10 log lines:
       > building
       > Executing setuptoolsBuildPhase
       > python docs/build/main.py
       > writing 150 example files to /build/source/docs/.tmp_examples
       > generated ansi output to /build/source/docs/.tmp_examples/devtools_main.html
       > mkdocs build
       > ERROR    -  Config value 'plugins': The "mike" plugin is not installed
       > Aborted with 1 Configuration Errors!
       > make: *** [Makefile:119: docs] Error 1
       > /nix/store/0swa08bbslxc9wbfixbcd196aa1117lx-stdenv-linux/setup: line 134: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/ysizhxlfi43mgjmv7wmcaplskkbh81sr-python3.11-pydantic-1.10.8.drv'.

```
