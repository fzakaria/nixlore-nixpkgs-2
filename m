From: "flosse" <flosse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lapce: 0.0.12 -> 0.1.0
Date: Sun, 15 May 2022 09:14:42 +0000
Message-ID: <173029.c1126892455@nixpkgs.nixlore.dev>
In-Reply-To: <173029@nixpkgs.nixlore.dev>
References: <173029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173029#issuecomment-1126892455
X-GitHub-Login: flosse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@marsam Thanks for updating/packaging `lapce`.

Unfortunately I get this error if I try to start `lapce`:
```
thread 'main' panicked at 'launch failed: Other(window build error: Received multiple errors. Errors: `[NotSupported("lacking either libGL or libEGL so could not fallback to other"), NotSupported("both libGL and libEGL are not present")]` srgb false)', lapce-ui/src/app.rs:54:27
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
Do you have any ideas how to solve that? I tried to run it in `nix-shell -p xorg.libXcursor libGL` but without success.
