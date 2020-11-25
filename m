From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add override qemu_full
Date: Wed, 25 Nov 2020 22:11:41 +0000
Message-ID: <94370.rc530668294@nixpkgs.nixlore.dev>
In-Reply-To: <94370.rc530632907@nixpkgs.nixlore.dev>
References: <94370@nixpkgs.nixlore.dev> <94370.rc530632907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94370#discussion_r530668294
X-GitHub-Login: bb2020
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

Good idea. I did not realize how big `samba` package is. Is it going to be based on `qemu` or `qemu_kvm` ?
