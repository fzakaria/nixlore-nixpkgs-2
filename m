From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next: 21.11 iteration 1
Date: Fri, 05 Nov 2021 19:47:27 +0000
Message-ID: <144730.rc743935952@nixpkgs.nixlore.dev>
In-Reply-To: <144730.rc743577222@nixpkgs.nixlore.dev>
References: <144730@nixpkgs.nixlore.dev> <144730.rc743577222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144730#discussion_r743935952
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/khard/default.nix b/pkgs/applications/misc/khard/default.nix
> @@ -18,7 +18,7 @@ python3.pkgs.buildPythonApplication rec {
>      atomicwrites
>      configobj
>      vobject
> -    ruamel_yaml
> +    ruamel-yaml
>      ruamel_base

Fixing that right now. This can be entirely removed because ruamel-yaml propgogtes it. #144786
