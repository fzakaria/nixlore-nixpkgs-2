From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] interception-tools: 0.2.1 -> 0.6.6
Date: Sun, 06 Jun 2021 07:06:00 +0000
Message-ID: <125910.rc646086351@nixpkgs.nixlore.dev>
In-Reply-To: <125910.patch.ceab4362b243@nixpkgs.nixlore.dev>
References: <125910@nixpkgs.nixlore.dev> <125910.patch.ceab4362b243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125910#discussion_r646086351
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/interception-tools/default.nix b/pkgs/tools/inputmethods/interception-tools/default.nix
> @@ -2,27 +2,25 @@
>    libevdev, udev }:
>  
>  let
> -  version = "0.2.1";
> +  version = "0.6.6";
>    baseName = "interception-tools";
>  in stdenv.mkDerivation {
>    name = "${baseName}-${version}";

```suggestion
stdenv.mkDerivation rec {
  pname = "interception-tools";
  version = "0.6.6";
```
Remove the `let` binding.

GitHub won't let me apply suggestions to deleted lines. -.-
