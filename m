From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] systemd: build libudev.so "separately"
Date: Fri, 25 Sep 2020 14:03:49 +0000
Message-ID: <97051.c698947967@nixpkgs.nixlore.dev>
In-Reply-To: <97051@nixpkgs.nixlore.dev>
References: <97051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97051#issuecomment-698947967
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat would a `systemdMinimal`, as proposed in https://github.com/NixOS/nixpkgs/pull/98299 solve this sufficiently, as in, is the closure size acceptable?

Given you apparently need `dbus` to build systemd, which needs systemd itself, a `libudev.so` only wouldn't get us that far in the longer run anyways…
