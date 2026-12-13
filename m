From: "beviu" <beviu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcachefs-tools: 1.39.7 -> 1.40.1
Date: Sun, 13 Dec 2026 15:57:36 +0000
Message-ID: <601905.rc4904920949@nixpkgs.nixlore.dev>
In-Reply-To: <601905.patch.8a33930eccc1@nixpkgs.nixlore.dev>
References: <601905@nixpkgs.nixlore.dev> <601905.patch.8a33930eccc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601905#discussion_r4904920949
X-GitHub-Login: beviu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bc/bcachefs-tools/package.nix b/pkgs/by-name/bc/bcachefs-tools/package.nix
> @@ -27,48 +19,26 @@
>    versionCheckHook,
>    nixosTests,
>    installShellFiles,
> -  fuseSupport ? false,

There doesn't seem to be a way to disable FUSE support anymore.
