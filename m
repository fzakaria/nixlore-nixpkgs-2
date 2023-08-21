From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlive: some small refactors
Date: Mon, 21 Aug 2023 21:07:14 +0000
Message-ID: <250621.c1687043932@nixpkgs.nixlore.dev>
In-Reply-To: <250621@nixpkgs.nixlore.dev>
References: <250621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250621#issuecomment-1687043932
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One of the test fails on my machine, but also did before this PR:
```
texlive-test-binaries> building '/nix/store/6a16fffzdsh183b7jjb86hsp80nkg96b-texlive-test-binaries.drv'
texlive-test-binaries> failed 'pdfclose --version' (exit code: 1)
texlive-test-binaries> tested 436 binaries: 17 ignored, 2 broken, 1 failed
```
