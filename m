From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross compiling aarch64-multiplatform elm package returns Error "attribute 'runtimeShell' missing"
Date: Sun, 28 Aug 2022 23:21:33 +0000
Message-ID: <188296.c1229577424@nixpkgs.nixlore.dev>
In-Reply-To: <188296@nixpkgs.nixlore.dev>
References: <188296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188296#issuecomment-1229577424
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This error is super common: it happens when `makeWrapper` has been placed incorrectly into the `buildInputs` instead of `nativeBuildInputs` of some derivation.
