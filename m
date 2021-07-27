From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions: uniform extension naming convention
Date: Tue, 27 Jul 2021 04:03:17 +0000
Message-ID: <131589.c887190089@nixpkgs.nixlore.dev>
In-Reply-To: <131589@nixpkgs.nixlore.dev>
References: <131589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131589#issuecomment-887190089
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if you click on the CI failures details button, it points to line 1513 of default.nix from vscode-extensions
this is what it looks like
```
  aliases = self: super: {
    # aliases
    ms-vscode = lib.recursiveUpdate super.ms-vscode { inherit (super.golang) Go; };
  };
```

if you rename `Go` to `go`, it should fix that failure

Thank you for the PR!
