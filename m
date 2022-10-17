From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support.ocaml.dune: check for minimalOCamlVersion typo
Date: Mon, 17 Oct 2022 09:46:09 +0000
Message-ID: <126488.c1280586991@nixpkgs.nixlore.dev>
In-Reply-To: <126488@nixpkgs.nixlore.dev>
References: <126488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126488#issuecomment-1280586991
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Good! The `minimalOCamlVersion` attribute makes no sense to `stdenv.mkDerivation`. Can you please remove it from the `args` set before it is passed to `mkDerivation`? (There is a primitive `removeAttrs` that can be used for this purpose.)

We should also removeAttrs for `minimumOCamlVersion`  ?
