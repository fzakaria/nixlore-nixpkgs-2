From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remind: 03.03.05 -> 03.03.06
Date: Tue, 13 Apr 2021 11:54:25 +0000
Message-ID: <119297.rc612376685@nixpkgs.nixlore.dev>
In-Reply-To: <119297.rc612365598@nixpkgs.nixlore.dev>
References: <119297@nixpkgs.nixlore.dev> <119297.rc612365598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119297#discussion_r612376685
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/remind/default.nix b/pkgs/tools/misc/remind/default.nix
> @@ -1,6 +1,11 @@
> [...]
> +, tcllib
> +, makeWrapper
>  , tkremind ? true
> -} :
> +}:
>  
>  assert tkremind -> tk != null;
>  assert tkremind -> tcllib != null;

Unless someone uses overrides.
