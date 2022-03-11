From: "rbraley" <rbraley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `bazel_4` incorrect arch set for aarch64-darwin
Date: Fri, 11 Mar 2022 18:14:20 +0000
Message-ID: <151908.c1065362835@nixpkgs.nixlore.dev>
In-Reply-To: <151908@nixpkgs.nixlore.dev>
References: <151908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151908#issuecomment-1065362835
X-GitHub-Login: rbraley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to still be an issue. Symlinking sudo ln -s bazel-4.2.2-darwin-aarch64 bazel-4.2.2-darwin-arm64 in the /nix/store/1mr7dcx24li4fa9a5dhnylz8bcf2p0i9-bazel-4.2.2/bin directory makes it work. But how should this be fixed in future?
