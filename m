From: "dandanua" <dandanua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VS Code: Error about missing `jschardet` when opening menu/file
Date: Sun, 05 Jun 2022 09:42:09 +0000
Message-ID: <152939.c1146774054@nixpkgs.nixlore.dev>
In-Reply-To: <152939@nixpkgs.nixlore.dev>
References: <152939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152939#issuecomment-1146774054
X-GitHub-Login: dandanua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 

I believe this bug is not fully fixed. 

When I try to "Select Encoding" by pressing encoding button at the bottom right and then choose "Reopen with Encoding", the same error pops up 

```
Cannot find module 'jschardet'
Require stack: - electron/js2c/renderer_init
```

I've tried it in both vscode and vscodium, version `1.67.2`, `nixos-21.11`.

EDIT 
I've checked `unstable.vscodium` and there is no such bug.
