From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support.ocaml.dune: check for minimalOCamlVersion typo
Date: Thu, 10 Jun 2021 19:37:18 +0000
Message-ID: <126488.c858969247@nixpkgs.nixlore.dev>
In-Reply-To: <126488@nixpkgs.nixlore.dev>
References: <126488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126488#issuecomment-858969247
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good! The `minimalOCamlVersion` attribute makes no sense to `stdenv.mkDerivation`. Can you please remove it from the `args` set before it is passed to `mkDerivation`? (There is a primitive `removeAttrs` that can be used for this purpose.)
