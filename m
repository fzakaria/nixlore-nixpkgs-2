From: "nitrocode" <nitrocode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atmos: init at 1.4.28
Date: Tue, 13 Sep 2022 02:03:24 +0000
Message-ID: <189186.c1244803950@nixpkgs.nixlore.dev>
In-Reply-To: <189186@nixpkgs.nixlore.dev>
References: <189186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189186#issuecomment-1244803950
X-GitHub-Login: nitrocode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks onny!

```sh
$ nix run \
  --extra-experimental-features nix-command \
  --extra-experimental-features flakes \
   github:NixOS/nixpkgs#atmos version

v1.4.28
```

A few more questions for you if you don't mind.

- What is the process to backport it? Is that documented somewhere?
- When does 21.11 release come out? How often are release cycles?

Edit: Oh wow, I see it now when I run this

```sh
$ nix-shell -p atmos
these 43 paths will be fetched (71.47 MiB download, 325.28 MiB unpacked):
  /nix/store/1b9p07z77phvv2hf6gm9f28syp39f1ag-bash-5.1-p16

[nix-shell]$ atmos version
v1.4.28

```
