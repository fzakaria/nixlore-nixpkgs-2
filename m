From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skopeo: 1.2.3 -> 1.3.0
Date: Thu, 20 May 2021 08:45:52 +0000
Message-ID: <123780.rc635899957@nixpkgs.nixlore.dev>
In-Reply-To: <123780.rc635889232@nixpkgs.nixlore.dev>
References: <123780@nixpkgs.nixlore.dev> <123780.rc635889232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123780#discussion_r635899957
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/skopeo/default.nix b/pkgs/development/tools/skopeo/default.nix
> @@ -31,8 +31,7 @@ buildGoModule rec {
>  
>    nativeBuildInputs = [ pkg-config go-md2man installShellFiles makeWrapper ];
>  
> -  buildInputs = [ gpgme ]
> -  ++ lib.optionals stdenv.isLinux [ lvm2 btrfs-progs ];
> +  buildInputs = [ gpgme ] ++ lib.optionals stdenv.isLinux [ lvm2 btrfs-progs ];

This was the auto formatter, I reverted that change.
