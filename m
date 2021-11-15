From: "jmgao" <jmgao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add support for io_uring
Date: Mon, 15 Nov 2021 01:31:29 +0000
Message-ID: <146036.rc748952608@nixpkgs.nixlore.dev>
In-Reply-To: <146036.rc748923341@nixpkgs.nixlore.dev>
References: <146036@nixpkgs.nixlore.dev> <146036.rc748923341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146036#discussion_r748952608
X-GitHub-Login: jmgao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -23,6 +23,7 @@
>  , libiscsiSupport ? true, libiscsi
>  , smbdSupport ? false, samba
>  , tpmSupport ? true
> +, uringSupport ? stdenv.isLinux

Done.
