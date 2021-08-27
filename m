From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] remarshal: use toPythonApplication
Date: Fri, 27 Aug 2021 16:10:29 +0000
Message-ID: <135897.rc697560247@nixpkgs.nixlore.dev>
In-Reply-To: <135897.patch.0f486f599c6e@nixpkgs.nixlore.dev>
References: <135897@nixpkgs.nixlore.dev> <135897.patch.0f486f599c6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135897#discussion_r697560247
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7627,6 +7627,8 @@ in {
>  
>    relatorio = callPackage ../development/python-modules/relatorio { };
>  
> +  remarshal = callPackage ../development/tools/remarshal { };

it should probably go in `../development/python-modules/` if it's going to be included in the python package set
