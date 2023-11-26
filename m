From: "thenbe" <thenbe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsa-udev-rules: new rule for voyager keyboard
Date: Sun, 26 Nov 2023 18:41:57 +0000
Message-ID: <258292.rc1405458162@nixpkgs.nixlore.dev>
In-Reply-To: <258292.rc1405456992@nixpkgs.nixlore.dev>
References: <258292@nixpkgs.nixlore.dev> <258292.rc1405456992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258292#discussion_r1405458162
X-GitHub-Login: thenbe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zsa-udev-rules/default.nix b/pkgs/os-specific/linux/zsa-udev-rules/default.nix
> @@ -15,6 +15,9 @@ stdenv.mkDerivation rec {
>    dontConfigure = true;
>    dontBuild = true;
>    dontFixup = true;
> +  patches = [
> +    ./voyager.patch

TIL!
