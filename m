From: "behrica" <behrica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rPackages.Rserve does not install library Rserve and cli tools does not start
Date: Fri, 27 Jan 2023 19:46:06 +0000
Message-ID: <213007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213007
X-GitHub-Login: behrica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
rPackages.Rserve does not install library Rserve and cli tools does not start

### Steps To Reproduce
Steps to reproduce the behavior:
1.  nix-shell -p rPackages.Rserve
2. Run "R" in shell
3.  library(Rserve); run.Rserve() fails with  there is no package called ‘Rserve’

The `RServe` command line tolls gets installed by teh packge,
but starting it via `Rserve` fails with
Fatal error: R home directory is not defined

---
GitHub: https://github.com/NixOS/nixpkgs/issues/213007
