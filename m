From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ory-hydra: init at 1.10.7
Date: Sat, 13 Nov 2021 14:31:52 +0000
Message-ID: <145747.rc748729260@nixpkgs.nixlore.dev>
In-Reply-To: <145747.patch.7d39fb09b08e@nixpkgs.nixlore.dev>
References: <145747@nixpkgs.nixlore.dev> <145747.patch.7d39fb09b08e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145747#discussion_r748729260
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16875,6 +16875,8 @@ with pkgs;
>  
>    hydra-check = with python3.pkgs; toPythonApplication hydra-check;
>  
> +  ory-hydra = callPackage ../applications/misc/ory-hydra { };

I'd place it near packages that start with `o`, although it has `hydra` in it's name.
