From: "queezle42" <queezle42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bison: Test failures while building with qemu-binfmt (e.g. armv7l-linux)
Date: Wed, 12 Jan 2022 00:00:27 +0000
Message-ID: <154308.c1010486021@nixpkgs.nixlore.dev>
In-Reply-To: <154308@nixpkgs.nixlore.dev>
References: <154308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154308#issuecomment-1010486021
X-GitHub-Login: queezle42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So far I could reproduce this on two machines (similar hardware/configuration though). I have asked friends to verify this and will have more results later.

I have also reproduced the bug without flakes (`nix build -f. bash --argstr system armv7l-linux`)

Here is my testsuite.dir from a failed run: [testsuite.dir.zip](https://github.com/NixOS/nixpkgs/files/7850574/testsuite.dir.zip)
