From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SD card does not boot on Raspberry PI 4 (or at least uart does not work)
Date: Sun, 21 Apr 2024 22:47:49 +0000
Message-ID: <213504.c2068233674@nixpkgs.nixlore.dev>
In-Reply-To: <213504@nixpkgs.nixlore.dev>
References: <213504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213504#issuecomment-2068233674
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given this is over a year old, and other people have since been using the current images on Raspberry Pi, I'm tentatively closing. The kernel and U-Boot also have seen sizeable updates.

Note, for anyone reading this in the future, that `Starting kernel ...` is the last thing that U-Boot outputs when starting the kernel. At this point ***it has to be assumed*** that the kernel is actually running.

If anyone is seeing similar symptoms, please open a new issue with details about your current situation. Keeping this open for possible future boot issues on Raspberry Pi 4 is problematic as it is possible many are unrelated.
