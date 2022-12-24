From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jabref: 5.7 -> 5.9
Date: Sat, 24 Dec 2022 12:42:06 +0000
Message-ID: <205299.rc1056813859@nixpkgs.nixlore.dev>
In-Reply-To: <205299.rc1044804862@nixpkgs.nixlore.dev>
References: <205299@nixpkgs.nixlore.dev> <205299.rc1044804862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205299#discussion_r1056813859
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/jabref/default.nix b/pkgs/applications/office/jabref/default.nix
> @@ -41,6 +41,9 @@ stdenv.mkDerivation rec {
>      pname = "${pname}-deps";
>      inherit src version;
>  
> +    postPatch = ''
> +      sed -i -e 's/VERSION_18/VERSION_17/g' build.gradle
> +    '';

This is another patch which is removed. The remained patch is needed.
