From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl8821ce: unstable-2021-03-21 -> 2021-06-06
Date: Tue, 08 Jun 2021 16:38:27 +0000
Message-ID: <126229.rc647613964@nixpkgs.nixlore.dev>
In-Reply-To: <126229.patch.57e51b50b7f7@nixpkgs.nixlore.dev>
References: <126229@nixpkgs.nixlore.dev> <126229.patch.57e51b50b7f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126229#discussion_r647613964
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rtl8821ce/default.nix b/pkgs/os-specific/linux/rtl8821ce/default.nix
> @@ -2,13 +2,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "rtl8821ce-${kernel.version}";

```suggestion
  pname = "rtl8821ce";
```
