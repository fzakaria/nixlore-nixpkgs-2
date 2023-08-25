From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RFC 140] Simple package paths, part 1a: Checking tool
Date: Fri, 25 Aug 2023 07:29:36 +0000
Message-ID: <250885.rc1305293451@nixpkgs.nixlore.dev>
In-Reply-To: <250885.r1595087574@nixpkgs.nixlore.dev>
References: <250885@nixpkgs.nixlore.dev> <250885.r1595087574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250885#discussion_r1305293451
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/by-name/src/main.rs b/pkgs/test/by-name/src/main.rs
> @@ -0,0 +1,118 @@
> [...]
> +use anyhow::Context;
> +use clap::Parser;
> +use colored::Colorize;
> +use std::ffi::OsStr;
> +use std::ffi::OsString;
> +use std::io;
> +use std::path::Path;
> +use std::path::PathBuf;

```suggestion
use std::path::{Path, PathBuf};
```
