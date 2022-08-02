From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tpm2-pytss: propagate setuptools-scm, fixes build of tpm2-pkcs11
Date: Tue, 02 Aug 2022 01:02:58 +0000
Message-ID: <183798.c1201899303@nixpkgs.nixlore.dev>
In-Reply-To: <183798@nixpkgs.nixlore.dev>
References: <183798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183798#issuecomment-1201899303
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe `propagatedNativeBuildInputs` is used for this purpose.

*edit* Nope, the `tpm2-pkcs11` build doesn't succeed when moving `setuptools-scm` out of `buildInputs`, either to `nativeBuildInputs` or `propagatedNativeBuildInputs`.
