From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] govers: switch to fetchFromGitHub
Date: Wed, 09 Mar 2022 15:00:46 +0000
Message-ID: <163428.rc822741421@nixpkgs.nixlore.dev>
In-Reply-To: <163428.rc822737389@nixpkgs.nixlore.dev>
References: <163428@nixpkgs.nixlore.dev> <163428.rc822737389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163428#discussion_r822741421
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/govers/default.nix b/pkgs/development/tools/govers/default.nix
> @@ -1,16 +1,16 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "rogpeppe";
> +    repo = "govers";
> +    rev = "77fd787551fc5e7ae30696e009e334d52d2d3a43";
> +    sha256 = "sha256-lpc8wFKAB+A8mBm9q3qNzTM8ktFS1MYdIvZVFP0eiIs=";
>    };
>  
>    dontRenameImports = true;

I don't think adding/removing meta trigger any builds.
