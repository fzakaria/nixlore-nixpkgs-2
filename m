From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shared-mime-info: split outputs
Date: Sun, 22 Aug 2021 21:30:40 +0000
Message-ID: <135343.rc693559938@nixpkgs.nixlore.dev>
In-Reply-To: <135343.patch.7feefdc31c1c@nixpkgs.nixlore.dev>
References: <135343@nixpkgs.nixlore.dev> <135343.patch.7feefdc31c1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135343#discussion_r693559938
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/shared-mime-info/default.nix b/pkgs/data/misc/shared-mime-info/default.nix
> @@ -53,6 +53,8 @@ stdenv.mkDerivation rec {
>      "-Dupdate-mimedb=true"
>    ];
>  
> +  outputs = [ "out" "dev" "man" ];

Conventionally, it goes after pname/version
