From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gzip: make reproducible when GZIP_NO_TIMESTAMPS is set
Date: Sat, 07 Jan 2023 09:19:36 +0000
Message-ID: <209371.c1374423504@nixpkgs.nixlore.dev>
In-Reply-To: <209371@nixpkgs.nixlore.dev>
References: <209371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209371#issuecomment-1374423504
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that the behaviour is only changed when that env variable is set, generally meaning that people already want a reproducible build in their current environment.

Unfortunately `nix-shell` also sets `SOURCE_DATE_EPOCH`, and people use that currently. This will no longer be an issue once / when / if in the far future the new `nix` cli is marked stable, and we can tell everybody to just use that, but currently, well..
