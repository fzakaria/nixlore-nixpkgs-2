From: "jacobfoard" <jacobfoard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `bazel_4` incorrect arch set for aarch64-darwin
Date: Mon, 14 Mar 2022 18:06:48 +0000
Message-ID: <151908.c1067130304@nixpkgs.nixlore.dev>
In-Reply-To: <151908@nixpkgs.nixlore.dev>
References: <151908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151908#issuecomment-1067130304
X-GitHub-Login: jacobfoard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is also an issue with `bazel_5` since it uses the same logic for determining the arch name https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/tools/build-managers/bazel/bazel_5/default.nix#L129
