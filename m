From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flyctl hangs on startup when run under github-runner
Date: Fri, 26 May 2023 01:27:16 +0000
Message-ID: <233821.c1563696035@nixpkgs.nixlore.dev>
In-Reply-To: <233821@nixpkgs.nixlore.dev>
References: <233821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233821#issuecomment-1563696035
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

<s>Your suggestion brought an idea up - since the github runner is running in an FHS userenv, which includes a chroot-like env, and the program is loading dynamic libraries, might having mismatched libraries cause issues? Concretely, this is an FHS userenv built by nixpkgs release-22.11, used by a dynamically-linked program built with a nixpkgs-unstable toolchain. I believe the versions match up, but that seems like a factor I hadn't tested yet.</s>

Update: Nope, I had tried that, and it didn't trigger the bug. Back to the drawing board!
