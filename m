From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: better warning and error messages
Date: Mon, 16 Aug 2021 10:35:01 +0000
Message-ID: <134215.c899405530@nixpkgs.nixlore.dev>
In-Reply-To: <134215@nixpkgs.nixlore.dev>
References: <134215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134215#issuecomment-899405530
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. but I find it hard to imagine that there should be builds that rely on the existence of broken symlinks.

@Infinisil wrote this though https://github.com/NixOS/nix/pull/4790, which is for the builtin builder used by nix-env.

A symlink can become valid on a system when it has an absolute path. I am not aware of an instance of this.
