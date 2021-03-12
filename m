From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virt-Manager: Can't use UEFI in QEMU
Date: Fri, 12 Mar 2021 01:19:55 +0000
Message-ID: <115996.c797165976@nixpkgs.nixlore.dev>
In-Reply-To: <115996@nixpkgs.nixlore.dev>
References: <115996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115996#issuecomment-797165976
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tangentially (since it was your initial goal), for `uefi-x86_64` you can build the `build.vm` attribute which builds a convenient wrapper around QEMU to launch the VM.
