From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add LTS version of GnuPG and update libgcrypt to latest LTS version
Date: Sun, 16 Apr 2023 05:27:13 +0000
Message-ID: <226006.rc1167716341@nixpkgs.nixlore.dev>
In-Reply-To: <226006.rc1167674157@nixpkgs.nixlore.dev>
References: <226006@nixpkgs.nixlore.dev> <226006.rc1167674157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226006#discussion_r1167716341
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gnupg/24.nix b/pkgs/tools/security/gnupg/24.nix
> @@ -16,45 +20,44 @@ stdenv.mkDerivation rec {
> [...]
>      "--with-libgpg-error-prefix=${libgpg-error.dev}"
>      "--with-libgcrypt-prefix=${libgcrypt.dev}"
>      "--with-libassuan-prefix=${libassuan.dev}"
>      "--with-ksba-prefix=${libksba.dev}"
>      "--with-npth-prefix=${npth}"
> -  ] ++ lib.optional guiSupport "--with-pinentry-pgm=${pinentry}/${pinentryBinaryPath}"
> +  ]
> +  ++ lib.optional guiSupport "--with-pinentry-pgm=${pinentry}/${pinentryBinaryPath}"

Out of curiosity: What are the benefits of the old formatting? Is it a project wide preference?
