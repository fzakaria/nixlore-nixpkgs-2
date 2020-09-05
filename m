From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] systemd: build libudev.so "separately"
Date: Sat, 05 Sep 2020 09:24:01 +0000
Message-ID: <97051.c687578008@nixpkgs.nixlore.dev>
In-Reply-To: <97051@nixpkgs.nixlore.dev>
References: <97051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97051#issuecomment-687578008
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I could see that... but as the derivations are written so far, to get `udev.pc` you basically need to build the `systemd` attribute, and you can't use that as a build-time dependency of `lvm2` (for example).

Yeah, as written [here](https://github.com/NixOS/nixpkgs/pull/97051#pullrequestreview-482772666), the `udev` and `systemd` derivations would need to be much more separated (and only share `src` and `patches`)
