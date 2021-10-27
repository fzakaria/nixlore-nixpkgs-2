From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] treewide: fix cffi-related cross-compilation
Date: Wed, 27 Oct 2021 19:17:31 +0000
Message-ID: <142301.rc737772907@nixpkgs.nixlore.dev>
In-Reply-To: <142301.patch.8b5546f10e12@nixpkgs.nixlore.dev>
References: <142301@nixpkgs.nixlore.dev> <142301.patch.8b5546f10e12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142301#discussion_r737772907
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/smbus-cffi/default.nix b/pkgs/development/python-modules/smbus-cffi/default.nix
> @@ -24,6 +24,8 @@ buildPythonPackage rec {
>      })
>    ];
>  
> +  propagatedNativeBuildInputs = [ cffi ];

typo in commit message: smbuss -> smbus
