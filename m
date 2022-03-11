From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] funkin: init at 0.4.1
Date: Fri, 11 Mar 2022 17:22:38 +0000
Message-ID: <163583.c1065322684@nixpkgs.nixlore.dev>
In-Reply-To: <163583@nixpkgs.nixlore.dev>
References: <163583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163583#issuecomment-1065322684
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like ofborg ignore the broken flag somehow

Please read the evaluation's error message.

```console
error: anonymous function at /nix/store/vm6r3qlhdgxlxcq2nf50z1hls0v31n4p-source/pkgs/games/funkin/default.nix:1:1 called without required argument 'alsaLib'
```

[`alsaLib` is an alias](https://github.com/NixOS/nixpkgs/blob/28721c55c5469e5372f521cfe81f9b1e3468d028/pkgs/top-level/aliases.nix#L60), new packages shouldn't use aliases.
