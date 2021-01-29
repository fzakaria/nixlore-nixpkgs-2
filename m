From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libxslt: use python3 on darwin
Date: Fri, 29 Jan 2021 22:42:27 +0000
Message-ID: <111212.rc567133438@nixpkgs.nixlore.dev>
In-Reply-To: <111212.patch.ca3bb6486fd7@nixpkgs.nixlore.dev>
References: <111212@nixpkgs.nixlore.dev> <111212.patch.ca3bb6486fd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111212#discussion_r567133438
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15555,7 +15555,7 @@ in
>    libxmp = callPackage ../development/libraries/libxmp { };
>  
>    libxslt = callPackage ../development/libraries/libxslt {
> -    python = if stdenv.isDarwin then python2 else python3;
> +    python = python3;

I think we should remove the overwrite entirely and just use python3 in inputs. Thats less confusing and more straight forward.
