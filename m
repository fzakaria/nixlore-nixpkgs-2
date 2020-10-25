From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] use libsForQt512
Date: Sun, 25 Oct 2020 08:57:09 +0000
Message-ID: <101411.c716114704@nixpkgs.nixlore.dev>
In-Reply-To: <101411@nixpkgs.nixlore.dev>
References: <101411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101411#issuecomment-716114704
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Only building against `libsForQt512` looked correct. When I build `dolphinEmuMaster` on `unstable` the ui also looks bad.

I can't reproduce this **on https://github.com/NixOS/nixpkgs/pull/101369** - building with either qt5 there gives an OK looking UI, to my view. Perhaps your environment is polluted, but that doesn't matter with https://github.com/NixOS/nixpkgs/pull/101369.
