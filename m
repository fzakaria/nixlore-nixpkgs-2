From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: adds tpm support
Date: Sun, 23 Aug 2020 01:02:32 +0000
Message-ID: <96019.rc475154891@nixpkgs.nixlore.dev>
In-Reply-To: <96019.patch.4e73ee6a53aa@nixpkgs.nixlore.dev>
References: <96019@nixpkgs.nixlore.dev> <96019.patch.4e73ee6a53aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96019#discussion_r475154891
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -18,6 +18,7 @@
>  , openGLSupport ? sdlSupport, mesa, epoxy, libdrm
>  , virglSupport ? openGLSupport, virglrenderer
>  , smbdSupport ? false, samba
> +, tpmSupport ? false

That would be:
```suggestion
, tpmSupport ? true
```
