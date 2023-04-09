From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] o: 2.58.0 -> 2.60.5
Date: Sun, 09 Apr 2023 16:41:43 +0000
Message-ID: <225427.rc1161311813@nixpkgs.nixlore.dev>
In-Reply-To: <225427.rc1161310583@nixpkgs.nixlore.dev>
References: <225427@nixpkgs.nixlore.dev> <225427.rc1161310583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225427#discussion_r1161311813
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29678,7 +29678,7 @@ with pkgs;
>  
>    edlin = callPackage ../applications/editors/edlin { };
>  
> -  o = callPackage ../applications/editors/o {
> +  orbiton = callPackage ../applications/editors/orbiton {
>      buildGoModule = buildGo119Module; # go 1.20 build failure
>    };

Can you add an alias in https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/aliases.nix as well? :)
