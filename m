From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skopeo: 1.2.3 -> 1.3.0
Date: Thu, 20 May 2021 08:31:39 +0000
Message-ID: <123780.rc635889232@nixpkgs.nixlore.dev>
In-Reply-To: <123780.patch.0afb6b137db4@nixpkgs.nixlore.dev>
References: <123780@nixpkgs.nixlore.dev> <123780.patch.0afb6b137db4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123780#discussion_r635889232
X-GitHub-Login: zowoq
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

Why is this included with the version bump?
