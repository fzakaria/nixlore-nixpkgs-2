From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: `overridePythonAttrs` should support `final: prev:` style overrides
Date: Mon, 31 Mar 2025 17:30:50 +0000
Message-ID: <258246.c2766907547@nixpkgs.nixlore.dev>
In-Reply-To: <258246@nixpkgs.nixlore.dev>
References: <258246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258246#issuecomment-2766907547
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As for `overridePythonAttrs`, it should be deprecated after `overrideAttrs` for Python packages is ready.

Here's the tracking issue:

- #379602

After fixing `overrideAttrs`, we could start to unify the check-related arguments taken by `buildPythonPackage` and `overrideAttrs` (i.e., `stdenv.mkDerivation`) and gradually fix the historical remaining that specifies `doInstallCheck` with `doCheck`.
