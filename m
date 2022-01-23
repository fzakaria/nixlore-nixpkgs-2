From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] giara: 0.3 -> 1.0
Date: Sun, 23 Jan 2022 07:21:07 +0000
Message-ID: <155137.rc790237355@nixpkgs.nixlore.dev>
In-Reply-To: <155137.rc790232479@nixpkgs.nixlore.dev>
References: <155137@nixpkgs.nixlore.dev> <155137.rc790232479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155137#discussion_r790237355
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/giara/default.nix b/pkgs/applications/networking/giara/default.nix
> @@ -25,24 +27,25 @@ python3.pkgs.buildPythonApplication rec {
> [...]
>      ninja
> -    wrapGAppsHook
> +    wrapGAppsHook4
>    ];
>  
>    buildInputs = [
> -    gtk3
> +    appstream

Ok, thanks ... moved to nativeBuildInputs. Can you explain shortly how can you tell which Inputs to use? or point to documentation. Thanks
