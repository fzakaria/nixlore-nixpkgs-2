From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode: Download location has changed
Date: Thu, 25 Mar 2021 15:19:15 +0000
Message-ID: <117592.c806936015@nixpkgs.nixlore.dev>
In-Reply-To: <117592@nixpkgs.nixlore.dev>
References: <117592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117592#issuecomment-806936015
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I personally like to use `nix repl` to quickly check what's happening on master:

```
 ~  nix repl
Welcome to Nix version 2.3.10. Type :? for help.

nix-repl> :l https://github.com/NixOS/Nixpkgs/archive/master.tar.gz
[21.5 MiB DL]Added 13690 variables.

nix-repl> vscode.version
"1.54.3"

nix-repl> vscode.src.urls
[ "https://update.code.visualstudio.com/1.54.3/linux-x64/stable" ]
```
