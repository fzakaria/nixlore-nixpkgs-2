From: "2gn" <2gn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions: Updated op-vscode from 1.0.0 to 1.0.1
Date: Wed, 27 Jul 2022 14:29:42 +0000
Message-ID: <182483.c1196836634@nixpkgs.nixlore.dev>
In-Reply-To: <182483@nixpkgs.nixlore.dev>
References: <182483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182483#issuecomment-1196836634
X-GitHub-Login: 2gn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is still failing. I think you forgot to add "with lib;" at meta field.
> 
> Certify to build the package every time you change it. So you can pick-up all these errors early.

After adding `with lib;` I ran the following command: 

```shell
nix-build -A pkgs.vscode-extensions.1Password.op-vscode
```

and it worked fine so this time it'll all be good. Sorry for bothering you.
