From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envoy: 1.26.3 -> 1.26.4
Date: Sun, 10 Sep 2023 18:26:20 +0000
Message-ID: <253329.c1712905450@nixpkgs.nixlore.dev>
In-Reply-To: <253329@nixpkgs.nixlore.dev>
References: <253329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253329#issuecomment-1712905450
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unable to reproduce this build and have received at least two other hashes for the deps when attempting to do so.

```
error: hash mismatch in fixed-output derivation '/nix/store/rw1jj11dwlfpmqir7bmaj4c8f619ccbv-envoy-1.26.4-deps.tar.gz.drv':
         specified: sha256-KcTh6Fd1EUXcXByPSwMVy5J/6VSVGWBmHr8asS1/ffU=
            got:    sha256-d8uj/uZP2bl5BqqzUwTigW61aYDUxeUh4XdWgKp0dcs=
```

```
error: hash mismatch in fixed-output derivation '/nix/store/rw1jj11dwlfpmqir7bmaj4c8f619ccbv-envoy-1.26.4-deps.tar.gz.drv':
         specified: sha256-KcTh6Fd1EUXcXByPSwMVy5J/6VSVGWBmHr8asS1/ffU=
            got:    sha256-RtXd/MfH57lbVHqvofv05rt8qqrJ6y3Eruqwm9E78wc=
```
