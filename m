From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 770 line incomprehensible error message
Date: Fri, 24 Feb 2023 07:28:35 +0000
Message-ID: <239351.c1604177665@nixpkgs.nixlore.dev>
In-Reply-To: <239351@nixpkgs.nixlore.dev>
References: <239351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239351#issuecomment-1604177665
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also note that the actual error message (without the `--show-trace`) is one liner:
```
$ nix eval -f '<nixpkgs>' pkgsMusl.hello --argstr system i686-linux
error: evaluation aborted with the following error message: 'unsupported platform for the pure Linux stdenv'
(use '--show-trace' to show detailed location information)
```
