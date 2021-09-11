From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] atkmm, cairomm, glibmm, pangomm: bump and rename
Date: Sat, 11 Sep 2021 14:59:54 +0000
Message-ID: <136893.rc706623130@nixpkgs.nixlore.dev>
In-Reply-To: <136893.patch.b3a525a022a9@nixpkgs.nixlore.dev>
References: <136893@nixpkgs.nixlore.dev> <136893.patch.b3a525a022a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136893#discussion_r706623130
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/atkmm/2.36.nix b/pkgs/development/libraries/atkmm/2.36.nix
> @@ -0,0 +1,33 @@
> [...]
> +      packageName = pname;
> +      versionPolicy = "odd-unstable";
> +    };
> +  };
> +
> +  meta = {
> +    description = "C++ wrappers for ATK accessibility toolkit";
> +    license = lib.licenses.lgpl21Plus;

Missing maintainer.
