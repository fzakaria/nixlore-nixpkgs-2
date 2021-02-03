From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uutils-coreutils: 2019-05-03 -> 0.0.3
Date: Wed, 03 Feb 2021 05:17:38 +0000
Message-ID: <111698.c772236631@nixpkgs.nixlore.dev>
In-Reply-To: <111698@nixpkgs.nixlore.dev>
References: <111698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111698#issuecomment-772236631
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
cd /build/source/docs && make man
make[1]: Entering directory '/build/source/docs'
Running Sphinx v3.3.1
WARNING: html_static_path entry '_static' does not exist
loading pickled environment... done
building [mo]: targets for 0 po files that are out of date
building [man]: all manpages
updating environment: 0 added, 0 changed, 0 removed
looking for now-outdated files... none found
writing... arch.1 { } uutils.1 { } done
build succeeded, 1 warning.

The manual pages are in _build/man.
make[1]: Leaving directory '/build/source/docs'
mkdir -p /usr/local/bin
mkdir: cannot create directory '/usr': Permission denied
make: *** [GNUmakefile:296: install] Error 1
```
