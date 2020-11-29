From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docbook to CommonMark Best Practices
Date: Sun, 29 Nov 2020 05:27:56 +0000
Message-ID: <105243.c735346214@nixpkgs.nixlore.dev>
In-Reply-To: <105243@nixpkgs.nixlore.dev>
References: <105243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105243#issuecomment-735346214
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about including how to do a quick pass with **pandoc**

```bash
nix run nixpkgs.pandoc --command pandoc -s --from docbook doc/builders/packages/weechat.xml --to commonmark -o doc/builders/packages/weechat.section.md
```
