From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libxslt: use python3 on darwin
Date: Sat, 30 Jan 2021 07:37:19 +0000
Message-ID: <111212.rc567212508@nixpkgs.nixlore.dev>
In-Reply-To: <111212.patch.ca3bb6486fd7@nixpkgs.nixlore.dev>
References: <111212@nixpkgs.nixlore.dev> <111212.patch.ca3bb6486fd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111212#discussion_r567212508
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3710,7 +3710,7 @@ in {
>  
>    libxslt = (toPythonModule (pkgs.libxslt.override {
>      pythonSupport = true;
> -    inherit python;
> +    python3 = python;

This looks awkward now, but this is what other packages do in this file.
