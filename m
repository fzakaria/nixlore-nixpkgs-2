From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p7zip: 17.04 -> 17.05
Date: Mon, 06 Mar 2023 20:20:10 +0000
Message-ID: <217846.rc1126991752@nixpkgs.nixlore.dev>
In-Reply-To: <217846.patch.cf7cd6f15156@nixpkgs.nixlore.dev>
References: <217846@nixpkgs.nixlore.dev> <217846.patch.cf7cd6f15156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217846#discussion_r1126991752
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/extractcode/7z.nix b/pkgs/development/python-modules/extractcode/7z.nix
> @@ -27,7 +27,7 @@ buildPythonPackage rec {
>  
>      rm 7z 7z.so
>      ln -s ${p7zip}/bin/7z 7z
> -    ln -s ${p7zip}/lib/p7zip/7z.so 7z.so
> +    ln -s ${p7zip.lib}/lib/p7zip/7z.so 7z.so

Maybe getLib then?
