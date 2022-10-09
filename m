From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] licenses: add libssh2 license
Date: Sun, 09 Oct 2022 14:50:38 +0000
Message-ID: <193476.rc990798530@nixpkgs.nixlore.dev>
In-Reply-To: <193476.patch.ef72b5f86e3a@nixpkgs.nixlore.dev>
References: <193476@nixpkgs.nixlore.dev> <193476.patch.ef72b5f86e3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193476#discussion_r990798530
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/freefilesync/default.nix b/pkgs/applications/networking/freefilesync/default.nix
> @@ -96,7 +96,7 @@ gcc12Stdenv.mkDerivation rec {
>    meta = with lib; {
>      description = "Open Source File Synchronization & Backup Software";
>      homepage = "https://freefilesync.org";
> -    license = licenses.gpl3Only;
> +    license = [ licenses.gpl3Only licenses.openssl licenses.curl licenses.libssh2 ];

```suggestion
    license = with licenses; [ gpl3Only openssl curl libssh2 ];
```
