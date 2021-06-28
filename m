From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnupg23: add variant for beta 2.3.3
Date: Mon, 28 Jun 2021 22:22:35 +0000
Message-ID: <121083.rc660153916@nixpkgs.nixlore.dev>
In-Reply-To: <121083.patch.4392b8163fae@nixpkgs.nixlore.dev>
References: <121083@nixpkgs.nixlore.dev> <121083.patch.4392b8163fae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121083#discussion_r660153916
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gnupg/23.nix b/pkgs/tools/security/gnupg/23.nix
> @@ -0,0 +1,104 @@
> [...]
> +    readline libusb1 gnutls adns openldap zlib bzip2 sqlite tpm2-tss
> +  ];
> +
> +  patches = [
> +    ./gnupg23-fix-libusb-include-path.patch
> +    ./0001-dirmngr-Only-use-SKS-pool-CA-for-SKS-pool.patch
> +    ./tests-add-test-cases-for-import-without-uid.patch
> +    #./allow-import-of-previously-known-keys-even-without-UI.patch

This might be a reason not to merge. This was a lazy hack that I've always meant to undo, but now don't have the time/focus to do so.
