From: "0xbe7a" <0xbe7a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.rich: 10.16.2 -> 11.0.0
Date: Sat, 15 Jan 2022 17:37:33 +0000
Message-ID: <154858.rc785335731@nixpkgs.nixlore.dev>
In-Reply-To: <154858.rc785334944@nixpkgs.nixlore.dev>
References: <154858@nixpkgs.nixlore.dev> <154858.rc785334944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154858#discussion_r785335731
X-GitHub-Login: 0xbe7a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/treex/default.nix b/pkgs/development/python-modules/treex/default.nix
> @@ -31,6 +31,11 @@ buildPythonPackage rec {
>      ./relax-deps.patch
>    ];
>  
> +  postPatch = ''

ah sorry, missed that
