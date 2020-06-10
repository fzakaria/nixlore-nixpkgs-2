From: "cript0nauta" <cript0nauta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpvScripts.simple-mpv-webui: init at 1.0.0
Date: Wed, 10 Jun 2020 03:48:53 +0000
Message-ID: <89262.rc437843999@nixpkgs.nixlore.dev>
In-Reply-To: <89262.rc436288972@nixpkgs.nixlore.dev>
References: <89262@nixpkgs.nixlore.dev> <89262.rc436288972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89262#discussion_r437843999
X-GitHub-Login: cript0nauta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20967,6 +20967,7 @@ in
>    mpvScripts = recurseIntoAttrs {
>      convert = callPackage ../applications/video/mpv/scripts/convert.nix {};
>      mpris = callPackage ../applications/video/mpv/scripts/mpris.nix {};
> +    simple-mpv-webui = callPackage ../applications/video/mpv/scripts/simple-mpv-webui.nix {};

I personally prefer to use the same name as in the GitHub repo in order to make searching easier, even if it implies repeating "mpv". I think this approach is used in other places, such as Python packages (e.g. `pythonPackages.python-dateutil`).
