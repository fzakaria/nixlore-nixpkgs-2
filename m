From: "jakehamilton" <jakehamilton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode: Fails to register service workers breaking web views
Date: Mon, 29 Aug 2022 18:19:02 +0000
Message-ID: <188222.c1230689146@nixpkgs.nixlore.dev>
In-Reply-To: <188222@nixpkgs.nixlore.dev>
References: <188222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188222#issuecomment-1230689146
X-GitHub-Login: jakehamilton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should have put the version of VS Code in the issue, apologies for that. Here is what I get when I check the version (with my flake locked on `nixos/nixpkgs/release-22.05`):

```bash
➜ nix run .#vscode -- --version                          
1.69.2
3b889b090b5ad5793f524b5d1d39fda662b96a2a
x64
```

Switching my flake to `nixos/nixpkgs` so it'll be using `master`, I get:

```bash
➜ nix run .#vscode -- --version 
1.70.2
e4503b30fc78200f846c62cf8091b76ff5547662
x64
```

The issue persists for both of these versions unfortunately.
