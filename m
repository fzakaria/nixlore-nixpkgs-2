From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Sun, 11 Sep 2022 08:47:23 +0000
Message-ID: <189539.c1242918976@nixpkgs.nixlore.dev>
In-Reply-To: <189539@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#issuecomment-1242918976
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While trying to use this, I ran into an issue.
I'm `callPackage`ing buildNpmPackage from a recent nixpkgs master.

```
npm ERR! code EACCES
npm ERR! syscall mkdir
npm ERR! path /nix/store/pvnyiz81cb8gy9cxfdx83ls0jhfag0m3-trainsearch-1.0.0-npm-deps/_cacache/tmp
npm ERR! errno -13
npm ERR! 
npm ERR! Your cache folder contains root-owned files, due to a bug in
npm ERR! previous versions of npm which has since been addressed.
npm ERR! 
npm ERR! To permanently fix this problem, please run:
npm ERR!   sudo chown -R 1000:100 "/nix/store/pvnyiz81cb8gy9cxfdx83ls0jhfag0m3-trainsearch-1.0.0-npm-deps"

npm ERR! Log files were not written due to an error writing to the directory: /nix/store/pvnyiz81cb8gy9cxfdx83ls0jhfag0m3-trainsearch-1.0.0-npm-deps/_logs
npm ERR! You can rerun the command with `--loglevel=verbose` to see the logs in your terminal
