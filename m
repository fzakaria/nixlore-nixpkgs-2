From: "jakehamilton" <jakehamilton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode: Fails to register service workers breaking web views
Date: Mon, 29 Aug 2022 18:26:35 +0000
Message-ID: <188222.c1230697089@nixpkgs.nixlore.dev>
In-Reply-To: <188222@nixpkgs.nixlore.dev>
References: <188222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188222#issuecomment-1230697089
X-GitHub-Login: jakehamilton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Out of curiosity I went back and tested an older revision to make sure and this version throws the same error:

```bash
➜ nix run .#vscode -- --version 
1.67.2
c3511e6c69bb39013c4a4b7b9566ec1ca73fc4d5
x64
```

This was tested setting my flake's `nixpkgs` input to `github:nixos/nixpkgs?rev=bf972dc380f36a3bf83db052380e55f0eaa7dcb6`.

This either means that the macOS build of VS Code has been broken for >=3 months or that there is some issue on the version of macOS I am on (`macOS Monterey 12.5.1`).
