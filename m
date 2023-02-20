From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadowsocks-rust: enable more optional features
Date: Mon, 20 Feb 2023 02:29:03 +0000
Message-ID: <214126.c1436216609@nixpkgs.nixlore.dev>
In-Reply-To: <214126@nixpkgs.nixlore.dev>
References: <214126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214126#issuecomment-1436216609
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out I should have used `buildFeatures` not `cargoBuildFeatures`, https://github.com/NixOS/nixpkgs/blob/1f8ac70db85189f2e58bc93259ab06b703d393ea/pkgs/build-support/rust/build-rust-package/default.nix#L115
