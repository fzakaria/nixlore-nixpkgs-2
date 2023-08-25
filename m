From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RFC 140] Simple package paths, part 1a: Checking tool
Date: Fri, 25 Aug 2023 07:28:26 +0000
Message-ID: <250885.rc1305292413@nixpkgs.nixlore.dev>
In-Reply-To: <250885.r1595087574@nixpkgs.nixlore.dev>
References: <250885@nixpkgs.nixlore.dev> <250885.r1595087574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250885#discussion_r1305292413
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/by-name/src/references.rs b/pkgs/test/by-name/src/references.rs
> @@ -0,0 +1,185 @@
> [...]
> +
> +use anyhow::Context;
> +use rnix::{Root, SyntaxKind::NODE_PATH};
> +use std::ffi::OsStr;
> +use std::fs::read_to_string;
> +use std::io;
> +use std::path::Path;
> +use std::path::PathBuf;

```suggestion
use std::path::{Path, PathBuf};
```
