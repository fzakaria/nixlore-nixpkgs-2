From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quartus-prime-lite : 20.1.1.720 -> 22.1std.0.915
Date: Tue, 14 Feb 2023 07:50:08 +0000
Message-ID: <204401.c1429277920@nixpkgs.nixlore.dev>
In-Reply-To: <204401@nixpkgs.nixlore.dev>
References: <204401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204401#issuecomment-1429277920
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ gh pr checkout 204401
$ nix-build -A quartus-prime-lite
...
error: hash mismatch in fixed-output derivation '/nix/store/wmbh6x1f1cwakmhay8z5wm7608yx3ywd-QuestaSetup-22.1std.0.915-linux.run.drv':
         specified: sha256-HRvJpQNIEsIWA4w4Daf6pmWb7BqHUnR1hdckFzuBFKs=
            got:    sha256-3AU6n0XbFnTAhaUgaSJPFPYIHCY2hQOhbvIJx4yfLtM=
```

Any ideas why that happened?
