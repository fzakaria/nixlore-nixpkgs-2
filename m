From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.idea: add m2_home and m2 variable
Date: Wed, 15 Dec 2021 16:44:59 +0000
Message-ID: <141142.rc769804048@nixpkgs.nixlore.dev>
In-Reply-To: <141142.rc764287826@nixpkgs.nixlore.dev>
References: <141142@nixpkgs.nixlore.dev> <141142.rc764287826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141142#discussion_r769804048
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/common.nix b/pkgs/applications/editors/jetbrains/common.nix
> @@ -81,6 +81,7 @@ with stdenv; lib.makeOverridable mkDerivation rec {
>          stdenv.cc.cc.lib libsecret e2fsprogs
>          libnotify
>        ] ++ extraLdPath)}" \
> +      ${lib.concatStringsSep " " extraWrapperArgs} \

I'm not sure i understand what you mean.
