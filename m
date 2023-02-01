From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kitty: 0.26.5 -> 0.27.0
Date: Wed, 01 Feb 2023 14:27:20 +0000
Message-ID: <213978.rc1093299241@nixpkgs.nixlore.dev>
In-Reply-To: <213978.rc1093287403@nixpkgs.nixlore.dev>
References: <213978@nixpkgs.nixlore.dev> <213978.rc1093287403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213978#discussion_r1093299241
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/kitty/default.nix b/pkgs/applications/terminal-emulators/kitty/default.nix
> @@ -67,6 +70,7 @@ buildPythonApplication rec {
>      sphinx-copybutton
>      sphinxext-opengraph
>      sphinx-inline-tabs
> +    go

`go-modules.nix` is only fetching the go modules for use by the kitty build setup. The go binary is called from this setup.py: https://github.com/kovidgoyal/kitty/blob/v0.27.0/setup.py#L910
