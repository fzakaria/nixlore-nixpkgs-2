From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qmk: init at 0.0.45
Date: Mon, 21 Jun 2021 15:54:39 +0000
Message-ID: <118340.c865149209@nixpkgs.nixlore.dev>
In-Reply-To: <118340@nixpkgs.nixlore.dev>
References: <118340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118340#issuecomment-865149209
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

QMK is a different thing.

The workflow of a QMK hacker (?) is

1. Download QMK Firmware source code
2. Modify it (more accurately, only the specific parts of the code related to the specific firmware you are interested)
3. Compile it (more accurately, only the firmware you are interested)
4. Flash it to the keyboard/mouse/trackpad/&c.

QMK CLI is a tool that implements this workflow. Packaging `qmk_firmware` would not be so useful in this regard, it was not made to be distributed as an opaque binary file.

Maybe an exaggerated analogy can be useful. Think on `qmk_firmware` as the Linux kernel, and `qmk_cli` as `make menuconfig`.

As an aside, the state of Python packaging is confusing at least, but I would say Dantesque.
