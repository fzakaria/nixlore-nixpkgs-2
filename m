From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libtmux: 0.10.3 -> 0.11.0, tmuxp: 1.9.2 -> 1.11.0
Date: Mon, 25 Apr 2022 19:22:15 +0000
Message-ID: <170276.rc857953067@nixpkgs.nixlore.dev>
In-Reply-To: <170276.patch.b69a38ffbe06@nixpkgs.nixlore.dev>
References: <170276@nixpkgs.nixlore.dev> <170276.patch.b69a38ffbe06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170276#discussion_r857953067
X-GitHub-Login: SuperSandro2000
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

But there are tests on GitHub. Can we run those?
