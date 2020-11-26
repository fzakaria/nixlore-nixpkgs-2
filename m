From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add override qemu_full
Date: Thu, 26 Nov 2020 01:54:50 +0000
Message-ID: <94370.rc530729555@nixpkgs.nixlore.dev>
In-Reply-To: <94370.rc530632907@nixpkgs.nixlore.dev>
References: <94370@nixpkgs.nixlore.dev> <94370.rc530632907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94370#discussion_r530729555
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -19,7 +19,7 @@
>  , cephSupport ? false, ceph
>  , openGLSupport ? sdlSupport, mesa, epoxy, libdrm
>  , virglSupport ? openGLSupport, virglrenderer
> -, smbdSupport ? false, samba
> +, smbdSupport ? true, samba

I think they are the same package and if not: I would use qemu_kvm because full.
