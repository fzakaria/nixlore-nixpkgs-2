From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovide: 0.8 -> 0.9
Date: Thu, 30 Jun 2022 16:02:07 +0000
Message-ID: <179706.c1171401014@nixpkgs.nixlore.dev>
In-Reply-To: <179706@nixpkgs.nixlore.dev>
References: <179706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179706#issuecomment-1171401014
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ck3d Correct, I'm getting:

```
thread 'main' panicked at 'called `Result::unwrap()` on an `Err` value: CreationErrors([OsError("Could not create EGL display object"), OsError("`glXQueryExtensionsString` found no glX extensions")])', src/window/mod.rs:347:10
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```

Note that I don't run NixOS at all, but rather an Ubuntu 22 with Nix installed.
