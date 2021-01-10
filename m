From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruby-modules gem-config: add exif
Date: Sun, 10 Jan 2021 07:29:06 +0000
Message-ID: <103349.rc554525199@nixpkgs.nixlore.dev>
In-Reply-To: <103349.patch.671dd83a29a6@nixpkgs.nixlore.dev>
References: <103349@nixpkgs.nixlore.dev> <103349.patch.671dd83a29a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103349#discussion_r554525199
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
> @@ -179,6 +179,10 @@ in
>      buildInputs = [ openssl ];
>    };
>  
> +  exif = attrs: {
> +    buildFlags = [ "--with-exif-dir=${libexif}" ];

Does this require libexif in buildInputs?
