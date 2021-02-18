From: "i077" <i077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] todoist: move to official electron app
Date: Thu, 18 Feb 2021 05:21:36 +0000
Message-ID: <113544.rc578140449@nixpkgs.nixlore.dev>
In-Reply-To: <113544.patch.483114e7616c@nixpkgs.nixlore.dev>
References: <113544@nixpkgs.nixlore.dev> <113544.patch.483114e7616c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113544#discussion_r578140449
X-GitHub-Login: i077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/todoist-electron/default.nix b/pkgs/applications/misc/todoist-electron/default.nix
> @@ -1,65 +1,51 @@
> [...]
> -    homepage = "https://github.com/KryDos/todoist-linux";
> -    description = "The Linux wrapper for Todoist web version";
> +    homepage = "https://todoist.com";
> +    description = "The official Todoist electron app";
>      platforms = [ "x86_64-linux" ];
> -    license = licenses.mit;
> -    maintainers = with maintainers; [ i077 ];
> +    license = lib.licenses.unfree;

```suggestion
    license = licenses.unfree;
```
