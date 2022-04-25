From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libtmux: 0.10.3 -> 0.11.0, tmuxp: 1.9.2 -> 1.11.0
Date: Mon, 25 Apr 2022 19:45:03 +0000
Message-ID: <170276.rc857970012@nixpkgs.nixlore.dev>
In-Reply-To: <170276.rc857953067@nixpkgs.nixlore.dev>
References: <170276@nixpkgs.nixlore.dev> <170276.rc857953067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170276#discussion_r857970012
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tmuxp/default.nix b/pkgs/tools/misc/tmuxp/default.nix
> @@ -6,11 +6,11 @@ let
> [...]
>  
>    src = pypkgs.fetchPypi {
>      inherit pname version;
> -    sha256 = "sha256-3RlTbIq7UGvEESMvncq97bhjJw8O4m+0aFVZgBQOwkM=";
> +    sha256 = "sha256-N5kZ+e17ZgLOCvV/lcT/hdG1VNqLxh98QOQyM0BmZCA=";
>    };
>  
>    # No tests in archive

I am not intending to change how the package is done but upgrade it to fix the build error now in master.
