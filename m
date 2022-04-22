From: "regiskuckaertz" <regiskuckaertz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Even more minimal JRE
Date: Fri, 22 Apr 2022 12:26:01 +0000
Message-ID: <169775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169775
X-GitHub-Login: regiskuckaertz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/c542baa0c894796c92a8173dead027f3b952c22e/pkgs/development/compilers/openjdk/jre.nix#L24

How would you feel about adding these options:
```
--no-header-files
  Excludes header files.
--no-man-pages
  Excludes man pages.
--compress=2
  Enable ZIP compression of resources
```

With jdk17_headless and the sole `java.base` module, it drops from 80 to 32MB.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/169775
