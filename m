From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rWrapper can't find pdflatex
Date: Tue, 30 Aug 2022 20:35:24 +0000
Message-ID: <189016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189016
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The last step of R CMD CHECK is pdf help file generation. This fails due to missing pdflatex binary. 

### Steps To Reproduce
Steps to reproduce the behavior:
1. R CMD BUILD mypackage
2. R CMD CHECK mypackage-0.0.1.tar.gz
3. error: can't find pdflatex

### Expected behavior
Successful R CMD check run with pdf generation. Probably a form of texlive should be included in the environment

### Additional context
x86_64, unstable nixpkgs

---
GitHub: https://github.com/NixOS/nixpkgs/issues/189016
