From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Issue with maturinBuildHook during cross-compilation
Date: Wed, 10 Mar 2021 15:24:51 +0000
Message-ID: <115601.c795599953@nixpkgs.nixlore.dev>
In-Reply-To: <115601@nixpkgs.nixlore.dev>
References: <115601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115601#issuecomment-795599953
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danieldk: Wow, very nice sleuthing.

What do you think our plan of action should be?
 (a) Fix this in nixpkgs by passing `--interpreter $(which python)` (or its moral equivalent)?
 (b) Pursue my PR from yesterday to pyo3/maturin to run the equivalent of "which" before invoking the binaries?
 (c) File a bug report with the rust standard library?
