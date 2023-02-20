From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/systemd-credentials-tpm2: Add tests for systemd credentials
Date: Mon, 20 Feb 2023 12:43:39 +0000
Message-ID: <217254.c1436953593@nixpkgs.nixlore.dev>
In-Reply-To: <217254@nixpkgs.nixlore.dev>
References: <217254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217254#issuecomment-1436953593
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails on aarch64 because the TPM device is called `tpm-tis-device` instead of `tpm-tis` on aarch64. The existing TPM tests don't handle this, but it should be an easy fix. I'll try fixing it, and if it doesn't work out I'll simply mark the test as `x86_64-linux`-only.
