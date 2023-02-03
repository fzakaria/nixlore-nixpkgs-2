From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars: update
Date: Fri, 03 Feb 2023 15:48:50 +0000
Message-ID: <214352.c1416053275@nixpkgs.nixlore.dev>
In-Reply-To: <214352@nixpkgs.nixlore.dev>
References: <214352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214352#issuecomment-1416053275
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@foolnotion please use grammars from `nvim-treesitter` instead, these should be more compatible

```nix
{
  plugin = (nvim-treesitter.withPlugins (ps:
    with ps; [
      c
      cmake
      cpp
      latex
      lua
      python
    ]));
}
```
