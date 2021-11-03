From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchFromGit{Hub,Lab}: add meta.changelog
Date: Wed, 03 Nov 2021 15:29:08 +0000
Message-ID: <144141.rc742061693@nixpkgs.nixlore.dev>
In-Reply-To: <144141.rc742039068@nixpkgs.nixlore.dev>
References: <144141@nixpkgs.nixlore.dev> <144141.rc742039068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144141#discussion_r742061693
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/vmfs-tools/default.nix b/pkgs/tools/filesystems/vmfs-tools/default.nix
> @@ -34,6 +34,6 @@ stdenv.mkDerivation rec {
>      maintainers = with maintainers; [ peterhoeg ];
>      license = licenses.gpl2;
>      platforms = platforms.linux;
> -    inherit (src.meta) homepage;
> +    inherit (src.meta) homepage changelog;

Ah the version here should be changed to `-unstable`
