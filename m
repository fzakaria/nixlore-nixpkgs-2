From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kitty: 0.26.5 -> 0.27.0
Date: Wed, 01 Feb 2023 14:17:54 +0000
Message-ID: <213978.rc1093287403@nixpkgs.nixlore.dev>
In-Reply-To: <213978.patch.f97c900845d9@nixpkgs.nixlore.dev>
References: <213978@nixpkgs.nixlore.dev> <213978.patch.f97c900845d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213978#discussion_r1093287403
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/kitty/default.nix b/pkgs/applications/terminal-emulators/kitty/default.nix
> @@ -67,6 +70,7 @@ buildPythonApplication rec {
>      sphinx-copybutton
>      sphinxext-opengraph
>      sphinx-inline-tabs
> +    go

Where do we use go when we build to module separate?
