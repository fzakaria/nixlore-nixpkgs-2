From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [staging-next] python3Packages:*, fixes
Date: Mon, 19 Apr 2021 00:18:32 +0000
Message-ID: <119819.rc615481441@nixpkgs.nixlore.dev>
In-Reply-To: <119819@nixpkgs.nixlore.dev>
References: <119819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119819#discussion_r615481441
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/lutris/default.nix b/pkgs/applications/misc/lutris/default.nix
> @@ -96,16 +97,17 @@ in buildPythonApplication rec {
>    ] ++ gstDeps;
>  
>    propagatedBuildInputs = [
> -    evdev
> +    dbus-python
>      distro
> +    evdev
> +    importlib-metadata

The repo does not contain any reference to importlib-metadata. https://github.com/lutris/lutris/search?q=importlib-metadata
