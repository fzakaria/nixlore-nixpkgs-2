From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] Support more FUSE packages on Darwin
Date: Thu, 01 Apr 2021 17:47:19 +0000
Message-ID: <118269.rc605838820@nixpkgs.nixlore.dev>
In-Reply-To: <118269.patch.c3614f71a2e3@nixpkgs.nixlore.dev>
References: <118269@nixpkgs.nixlore.dev> <118269.patch.c3614f71a2e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118269#discussion_r605838820
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sync/acd_cli/default.nix b/pkgs/applications/networking/sync/acd_cli/default.nix
> @@ -16,7 +16,7 @@ buildPythonApplication rec {
>    };
>  
>    propagatedBuildInputs = [ appdirs colorama dateutil fusepy requests
> -                            requests_toolbelt sqlalchemy ];
> +                            requests_toolbelt setuptools sqlalchemy ];

`setuptools` is required at runtime regardless of the platform.
