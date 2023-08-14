From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boot.initrd.systemd: make TPM2 modules optional
Date: Mon, 14 Aug 2023 16:56:18 +0000
Message-ID: <207969.r1577264128@nixpkgs.nixlore.dev>
In-Reply-To: <207969@nixpkgs.nixlore.dev>
References: <207969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207969#pullrequestreview-1577264128
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on an `armv7l` system which can't build with `tpm-crb`. Code changes LGTM.

Is this config option discoverable for anyone running into the problem? Should we include a note in the `enableTpm2` description? Is it possible to detect the missing module and print a NixOS-specific error? (I don't think any of that should hold up the PR, though.)

Reviewed-by: Majiir <Majiir@users.noreply.github.com>
