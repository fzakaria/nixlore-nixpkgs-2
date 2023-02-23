From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Thu, 23 Feb 2023 05:42:36 +0000
Message-ID: <209870.c1441243180@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1441243180
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On the latest Hydra build everything passed except one of the tests for `orc` on `aarch64-linux`:
> 
> ```
> 10/13 orc_test         FAIL            0.06s   exit status 1
> ```
> 
> https://hydra.nixos.org/build/210123941/nixlog/1
> 
> I will investigate.

https://gitlab.freedesktop.org/gstreamer/orc/-/issues/41
