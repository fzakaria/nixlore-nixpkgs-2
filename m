From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OVMF: add support for http boot
Date: Tue, 16 Feb 2021 00:44:09 +0000
Message-ID: <113243.rc576485814@nixpkgs.nixlore.dev>
In-Reply-To: <113243.patch.a964b3cb6f13@nixpkgs.nixlore.dev>
References: <113243@nixpkgs.nixlore.dev> <113243.patch.a964b3cb6f13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113243#discussion_r576485814
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/OVMF/default.nix b/pkgs/applications/virtualization/OVMF/default.nix
> @@ -31,6 +32,7 @@ edk2.mkDerivation projectDscPath {
>    buildFlags =
>      lib.optional secureBoot "-DSECURE_BOOT_ENABLE=TRUE"
>      ++ lib.optionals csmSupport [ "-D CSM_ENABLE" "-D FD_SIZE_2MB" ];

```suggestion
    ++ lib.optionals csmSupport [ "-D CSM_ENABLE" "-D FD_SIZE_2MB" ]
```
