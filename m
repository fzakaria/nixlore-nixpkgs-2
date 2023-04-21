From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qemu: allow to disable generation of documentation
Date: Fri, 21 Apr 2023 18:52:50 +0000
Message-ID: <227477.rc1174076609@nixpkgs.nixlore.dev>
In-Reply-To: <227477.patch.c407873d50f7@nixpkgs.nixlore.dev>
References: <227477@nixpkgs.nixlore.dev> <227477.patch.c407873d50f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227477#discussion_r1174076609
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -27,6 +27,7 @@
>  , tpmSupport ? true
>  , uringSupport ? stdenv.isLinux, liburing
>  , canokeySupport ? false, canokey-qemu
> +, docsSupport ? true

```suggestion
, enableDocs ? true
```
