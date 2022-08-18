From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/service/languagetool: init
Date: Thu, 18 Aug 2022 22:43:57 +0000
Message-ID: <187147.rc949659601@nixpkgs.nixlore.dev>
In-Reply-To: <187147.patch.93943b0d0029@nixpkgs.nixlore.dev>
References: <187147@nixpkgs.nixlore.dev> <187147.patch.93943b0d0029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187147#discussion_r949659601
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -273,6 +273,7 @@ in {
>    krb5 = discoverTests (import ./krb5 {});
>    ksm = handleTest ./ksm.nix {};
>    kubernetes = handleTestOn ["x86_64-linux"] ./kubernetes {};
> +  languagetool = handleTest ./languagetool.nix {};

this test could also be added to `passthru.tests` on the languageserver derivation :)
