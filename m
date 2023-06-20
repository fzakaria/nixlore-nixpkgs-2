From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: zenity (cross-compilation to aarch64-linux)
Date: Tue, 20 Jun 2023 10:33:49 +0000
Message-ID: <238440.c1598524767@nixpkgs.nixlore.dev>
In-Reply-To: <238440@nixpkgs.nixlore.dev>
References: <238440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238440#issuecomment-1598524767
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

greetings @avnik 

I know this is not cross compiling

```
git checkout a7adeadc7d4033048592fac7c87ca888d2a99d31
HEAD is now at a7adeadc7d4 Merge pull request #234467 from NixOS/backport-234399-to-release-23.05

[kirillvr@osaka:~/nixpkgs]$ nix-build -A gnome.zenity --argstr system aarch64-linux
/nix/store/k8gayy3j185nxj497ry4hi6lv8cmpa4s-zenity-3.92.0

```

can you provide step to reproduce
