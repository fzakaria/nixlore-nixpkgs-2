From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wooting: update udev rules
Date: Wed, 05 Jul 2023 12:48:39 +0000
Message-ID: <225055.rc1253059792@nixpkgs.nixlore.dev>
In-Reply-To: <225055.patch.519d8cf92da9@nixpkgs.nixlore.dev>
References: <225055@nixpkgs.nixlore.dev> <225055.patch.519d8cf92da9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225055#discussion_r1253059792
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/wooting-udev-rules/default.nix b/pkgs/os-specific/linux/wooting-udev-rules/default.nix
> @@ -2,9 +2,9 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "wooting-udev-rules";
> -  version = "20210525";
> +  version = "unstable-20230331";

```suggestion
  version = "unstable-2023-03-31";
```
for dates we use iso format
