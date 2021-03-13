From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: make-disk-image.sh doesn't work with partitionTableType="efi": Failed to open file system "/dev/block/254:1": No such file or directory
Date: Sat, 13 Mar 2021 07:54:05 +0000
Message-ID: <93381.c797886406@nixpkgs.nixlore.dev>
In-Reply-To: <93381@nixpkgs.nixlore.dev>
References: <93381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93381#issuecomment-797886406
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We now sometimes get this error (message) in blocker tests, e.g. the first run of [this test on Hydra](https://hydra.nixos.org/build/138895738#tabs-buildsteps) and I can't even make that test succeed locally. _Unfortunately I know little about topics around this._

EDIT: the logs looked like on aarch64 where it wasn't restarted and thus [those logs remain online](https://nix-cache.s3.amazonaws.com/log/kki4f01w2369il9798mc3bfqzcpl65ac-vm-test-run-installer-simpleUefiSystemdBoot.drv).
