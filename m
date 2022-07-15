From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix hdfview issue 179793 and bump hdfview to 3.1.4
Date: Fri, 15 Jul 2022 02:23:19 +0000
Message-ID: <180613.rc921750356@nixpkgs.nixlore.dev>
In-Reply-To: <180613.rc921534449@nixpkgs.nixlore.dev>
References: <180613@nixpkgs.nixlore.dev> <180613.rc921534449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180613#discussion_r921750356
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hdfview/default.nix b/pkgs/tools/misc/hdfview/default.nix
> @@ -2,29 +2,34 @@
> [...]
>    };
>  
>    nativeBuildInputs = [
> -    ant jdk
> -    nettools  # "hostname" required
> +    ant
> +    jdk
> +    nettools # "hostname" required

A careful observation and an elegant solution!
