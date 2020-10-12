From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gofer: init at 2.30b
Date: Mon, 12 Oct 2020 15:45:48 +0000
Message-ID: <100171.c707198679@nixpkgs.nixlore.dev>
In-Reply-To: <100171@nixpkgs.nixlore.dev>
References: <100171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100171#issuecomment-707198679
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not entirely sure how to go about doing this, but the `tar.gz` file that is downloaded has the following directory structure. Nix seems to `cd` into the `src` directory, but files such as `standard.prelude` need to be copied into `$out/lib` for the `goferc` executable to work.

```
.
├── [1.2K]  Readme
├── [4.2K]  array.gs
├── [ 29K]  cc.prelude
├── [1.2K]  demos
├── [1.1K]  docs
├── [ 288]  docsrc
├── [4.1K]  gofer.el
├── [740K]  gofer230a.tar.gz
├── [1.6K]  ioarray.gs
├── [2.1K]  iomonad.gs
├── [1.0K]  min.prelude
├── [ 27K]  nofloat.prelude
├── [ 192]  scripts
├── [ 19K]  simple.prelude
├── [1.3K]  src
└── [ 27K]  standard.prelude

 862K used in 5 directories, 11 files
```
