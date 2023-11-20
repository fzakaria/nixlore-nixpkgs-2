From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_44_=E2=86=92_45?=
Date: Mon, 20 Nov 2023 22:13:21 +0000
Message-ID: <247766.c1819888840@nixpkgs.nixlore.dev>
In-Reply-To: <247766@nixpkgs.nixlore.dev>
References: <247766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247766#issuecomment-1819888840
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * [ ]  The at-spi2 chromium [patch](https://github.com/NixOS/nixpkgs/pull/247766/commits/360bbbce42a8215b35f297f42d3c878cdd79b724) failed to apply [on chromium used by electron](https://hydra.nixos.org/build/241477681/nixlog/1), we probably need to apply [another](https://github.com/chromium/chromium/commit/fc09363b2278893790d131c72a4ed96ec9837624) one first for [old chromium](https://github.com/NixOS/nixpkgs/blob/6315a2afd42f198abb452105b5690aabc5317231/pkgs/development/tools/electron/info.json) but I did not test.

That is weird https://github.com/chromium/chromium/commit/fc09363b2278893790d131c72a4ed96ec9837624 is supposed to be part of [119.0.6024.0](https://github.com/chromium/chromium/releases/tag/119.0.6024.0) and electron appears to use newer version. cc @yu-re-ka 

> Is gnome extensions part of the scope?

@the-furry-hubofeverything  Feel free to open a PR against this branch.
