From: "Freed-Wu" <Freed-Wu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: texlive's texdoc has shell compleiton
Date: Tue, 11 Jul 2023 17:15:53 +0000
Message-ID: <242881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242881
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

texlive's texdoc has imported a `--print-completion`. Maybe we can support it.
```
texdoc --print-completion zsh
```
`texdoc --<TAB>` can work, `texdoc <TAB>` will search `texlive.tlpdb` to get the package names but
```
fatal: cannot open file `/nix/store/594rc5vh8hvrm960h4w8gamwc8n9vsn6-texlive-combined-full-2022-final-texmfroot/tlpkg/texlive.tlpdb' for reading: No such file or directory
```
So there is still something needed to be done :cry:

---
GitHub: https://github.com/NixOS/nixpkgs/issues/242881
