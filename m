From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust-analyzer: 2021-08-09 -> 2021-08-16
Date: Mon, 16 Aug 2021 16:57:10 +0000
Message-ID: <134300.c899665219@nixpkgs.nixlore.dev>
In-Reply-To: <134300@nixpkgs.nixlore.dev>
References: <134300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134300#issuecomment-899665219
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The one problem I see with including the binary first, is that you might not use the same version that they use. esbuild is updated relatively frequently and is pre 1.0, so an upgrade of esbuild might break this.

Do you mean to lock `esbuild` to the version they used? Since `esbuild` is in nixpkgs top level, it would not be preferred to keep multiple versions, unless someone requires one. So before the extension really breaks, I'll keep it using the global `esbuild`.
