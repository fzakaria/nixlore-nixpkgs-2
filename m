From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: etc
Date: Thu, 10 Jun 2021 19:59:38 +0000
Message-ID: <113661.rc649487959@nixpkgs.nixlore.dev>
In-Reply-To: <113661.rc649411733@nixpkgs.nixlore.dev>
References: <113661@nixpkgs.nixlore.dev> <113661.rc649411733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113661#discussion_r649487959
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/versions.nix b/lib/versions.nix
> @@ -1,13 +1,29 @@
> [...]
>  
>    /* Break a version string into its component parts.
>  
>       Example:
>         splitVersion "1.2.3"
>         => ["1" "2" "3"]
> +
> +     Remark: the builtins version of `splitVersion` -- which is

What would be the problem with "remark", except that it is an understatement. "Disclaimer" would be more appropriate IMO
...
