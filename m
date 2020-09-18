From: "gdamjan" <gdamjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] systemd: build libudev.so "separately"
Date: Fri, 18 Sep 2020 12:07:53 +0000
Message-ID: <97051.c694830132@nixpkgs.nixlore.dev>
In-Reply-To: <97051@nixpkgs.nixlore.dev>
References: <97051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97051#issuecomment-694830132
X-GitHub-Login: gdamjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Arch package has a relatively simple approach to this, in its split package for systemd/systemd-libs.

It boils down to these two lines, that copy the libraries that are then shipped in systemd-libs package:
https://github.com/archlinux/svntogit-packages/blob/packages/systemd/trunk/PKGBUILD#L177-L179
