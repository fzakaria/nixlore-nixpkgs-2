From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `yaml-to-dhall` is not included in `dhall-json`
Date: Sun, 30 Jan 2022 21:53:50 +0000
Message-ID: <157325.c1025240330@nixpkgs.nixlore.dev>
In-Reply-To: <157325@nixpkgs.nixlore.dev>
References: <157325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157325#issuecomment-1025240330
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, I closed too soon! I'm not able to find the `dhall-yaml` package:
```
❯ nix-shell -p dhall-yaml
error: undefined variable 'dhall-yaml' at (string):1:94
(use '--show-trace' to show detailed location information)
```
I'm finding this to be the case even as recent as commit 5efc8ca954272c4376ac929f4c5ffefcc20551d5.
