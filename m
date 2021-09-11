From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] atkmm, cairomm, glibmm, pangomm: bump and rename
Date: Sat, 11 Sep 2021 15:44:23 +0000
Message-ID: <136893.rc706627882@nixpkgs.nixlore.dev>
In-Reply-To: <136893.rc706623130@nixpkgs.nixlore.dev>
References: <136893@nixpkgs.nixlore.dev> <136893.rc706623130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136893#discussion_r706627882
X-GitHub-Login: amaxine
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

Same as `1.6` then :)
