From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wiimms-iso-tools: 3.02a -> 3.05a
Date: Mon, 30 Jan 2023 15:41:41 +0000
Message-ID: <213188.rc1090798922@nixpkgs.nixlore.dev>
In-Reply-To: <213188.patch.9e71ccc3b36b@nixpkgs.nixlore.dev>
References: <213188@nixpkgs.nixlore.dev> <213188.patch.9e71ccc3b36b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213188#discussion_r1090798922
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/wiimms-iso-tools/default.nix b/pkgs/tools/filesystems/wiimms-iso-tools/default.nix
> @@ -28,10 +28,10 @@ stdenv.mkDerivation rec {
>      patchShebangs setup.sh
>      patchShebangs gen-template.sh
>      patchShebangs gen-text-file.sh

```suggestion
    patchShebangs setup.sh gen-template.sh gen-text-file.sh
```
