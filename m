From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remind: 03.03.05 -> 03.03.06
Date: Tue, 13 Apr 2021 11:36:25 +0000
Message-ID: <119297.rc612365598@nixpkgs.nixlore.dev>
In-Reply-To: <119297.patch.14b80482e524@nixpkgs.nixlore.dev>
References: <119297@nixpkgs.nixlore.dev> <119297.patch.14b80482e524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119297#discussion_r612365598
X-GitHub-Login: SuperSandro2000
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

This is not required and does not do anything.
