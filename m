From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [22.05] cosign: apply patch for CVE-2022-35929
Date: Wed, 17 Aug 2022 08:01:55 +0000
Message-ID: <187071.c1217644331@nixpkgs.nixlore.dev>
In-Reply-To: <187071@nixpkgs.nixlore.dev>
References: <187071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187071#issuecomment-1217644331
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for opening this

> The verify-attestation subcommand is only available when the PKCS11 support is disabled (which is not our default case)

Just grabbing our default cosign it has the subcommand

```
λ nix shell github:nixos/nixpkgs/release-22.05#cosign

$ cosign --help
A tool for Container Signing, Verification and Storage in an OCI registry.

Usage:
  cosign [command]

Available Commands:
  attach             Provides utilities for attaching artifacts to other artifacts in a registry
# ...
  verify-attestation Verify an attestation on the supplied container image
  verify-blob        Verify a signature on the supplied blob
# ...
```
