From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/service/languagetool: init
Date: Sat, 20 Aug 2022 14:53:51 +0000
Message-ID: <187147.rc950704115@nixpkgs.nixlore.dev>
In-Reply-To: <187147.rc949659601@nixpkgs.nixlore.dev>
References: <187147@nixpkgs.nixlore.dev> <187147.rc949659601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187147#discussion_r950704115
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -273,6 +273,7 @@ in {
>    krb5 = discoverTests (import ./krb5 {});
>    ksm = handleTest ./ksm.nix {};
>    kubernetes = handleTestOn ["x86_64-linux"] ./kubernetes {};
> +  languagetool = handleTest ./languagetool.nix {};

I'll add it.
