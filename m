From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm-ostree: 2022.13 -> 2023.1
Date: Wed, 25 Jan 2023 21:08:47 +0000
Message-ID: <196164.c1404226083@nixpkgs.nixlore.dev>
In-Reply-To: <196164@nixpkgs.nixlore.dev>
References: <196164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196164#issuecomment-1404226083
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wegank, I rebased this onto #209870 and it built successfully:

```
$ nix build -f . -L rpm-ostree --argstr system aarch64-linux
...
rpm-ostree> shrinking RPATHs of ELF executables and libraries in /nix/store/p86fq1kylwrgm3bg0f8spqjnym9db801-rpm-ostree-2023.1-man
rpm-ostree> checking for references to /build/ in /nix/store/p86fq1kylwrgm3bg0f8spqjnym9db801-rpm-ostree-2023.1-man...
rpm-ostree> gzipping man pages under /nix/store/p86fq1kylwrgm3bg0f8spqjnym9db801-rpm-ostree-2023.1-man/share/man/
rpm-ostree> patching script interpreter paths in /nix/store/p86fq1kylwrgm3bg0f8spqjnym9db801-rpm-ostree-2023.1-man
rpm-ostree> shrinking RPATHs of ELF executables and libraries in /nix/store/kz3cs7vvskk53i8m688hrg575xfkbwls-rpm-ostree-2023.1-devdoc
rpm-ostree> checking for references to /build/ in /nix/store/kz3cs7vvskk53i8m688hrg575xfkbwls-rpm-ostree-2023.1-devdoc...
rpm-ostree> patching script interpreter paths in /nix/store/kz3cs7vvskk53i8m688hrg575xfkbwls-rpm-ostree-2023.1-devdoc
$
```
