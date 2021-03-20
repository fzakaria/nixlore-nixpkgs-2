From: "tex" <tex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-shell with xonsh
Date: Sat, 20 Mar 2021 20:20:05 +0000
Message-ID: <117057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117057
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I set xonsh as default shell with

```
  users.defaultUserShell = "/run/current-system/sw/bin/xonsh";
```

but when I do this

```
xonsh> nix-shell -p gcc
bash: cannot set terminal process group (-1): Inappropriate ioctl for device
bash: no job control in this shell
bash>
```

it gets me to bash. I would expect xonsh. Also it prints some weird error messages, but the package is installed and works.

Also now if I run nvim, it gets arror keys and other non-ascii characters incorrectly and tries print them instead of process them as it should.

Any idea?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/117057
