From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citrix_workspace: 22.05.0 -> 22.07.0
Date: Tue, 19 Jul 2022 08:09:40 +0000
Message-ID: <181223.rc924192891@nixpkgs.nixlore.dev>
In-Reply-To: <181223.patch.3e10c3cfa7a5@nixpkgs.nixlore.dev>
References: <181223@nixpkgs.nixlore.dev> <181223.patch.3e10c3cfa7a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181223#discussion_r924192891
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/citrix-workspace/sources.nix b/pkgs/applications/networking/remote/citrix-workspace/sources.nix
> @@ -87,6 +87,17 @@ let
> [...]
> +      homepage  = "https://www.citrix.com/downloads/workspace-app/linux/workspace-app-for-linux/workspace-app-for-linux-2205.html";
> +    };
> +
> +    "22.07.0" = {
> +      major     = "22";
> +      minor     = "7";
> +      patch     = "0";
> +      x64hash   = "1xf5hqshbzvl60msidnkl8xkjn17p86vxdwzph64pb1ymmw48zm1";

Previously we always used the value from the Citrix website which has a different format, e.g. in this case a17e4478ad3eac4b0cbc9fb7be0dba2758393ba2d3b6a82b3074ff053586c5f5
