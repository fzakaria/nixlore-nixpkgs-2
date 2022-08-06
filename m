From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buttercup-desktop: 2.14.2 -> 2.16.0
Date: Sat, 06 Aug 2022 17:46:22 +0000
Message-ID: <185115.rc939555525@nixpkgs.nixlore.dev>
In-Reply-To: <185115.patch.df9bc0dbc502@nixpkgs.nixlore.dev>
References: <185115@nixpkgs.nixlore.dev> <185115.patch.df9bc0dbc502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185115#discussion_r939555525
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/buttercup-desktop/default.nix b/pkgs/tools/security/buttercup-desktop/default.nix
> @@ -2,11 +2,11 @@
>  
>  let
>    pname = "buttercup-desktop";
> -  version = "2.14.2";
> +  version = "2.16.0";
>    name = "${pname}-${version}";

```suggestion
```
all appimage tools now understand pname+version, so we no longer need name.
