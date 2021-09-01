From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxHeaders: 5.12 -> 5.14
Date: Wed, 01 Sep 2021 13:21:09 +0000
Message-ID: <136358.c910280119@nixpkgs.nixlore.dev>
In-Reply-To: <136358@nixpkgs.nixlore.dev>
References: <136358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136358#issuecomment-910280119
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why skip gcc 4.8?

4.8 did not require patching (`nix build -f . gcc48` worked as is). Looking at the `libsanitizer` directory in `gcc-4.9` `ioctl` interceptors are not there yet.

I guess it was added at gcc-4.9+ times. Maybe in https://gcc.gnu.org/git/?p=gcc.git;a=commitdiff;h=ef1b3fda32c08e9bd6977b96e1e619aae3e3726a
