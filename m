From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cachecontrol: 0.12.6 -> 0.12.8
Date: Sun, 31 Oct 2021 13:05:22 +0000
Message-ID: <143986.rc739808452@nixpkgs.nixlore.dev>
In-Reply-To: <143986.patch.ff3a4fd57c67@nixpkgs.nixlore.dev>
References: <143986@nixpkgs.nixlore.dev> <143986.patch.ff3a4fd57c67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143986#discussion_r739808452
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cachecontrol/default.nix b/pkgs/development/python-modules/cachecontrol/default.nix
> @@ -1,34 +1,46 @@
> [...]
>  
>    meta = with lib; {
> -    homepage = "https://github.com/ionrock/cachecontrol";
>      description = "Httplib2 caching for requests";
> +    homepage = "https://github.com/ionrock/cachecontrol";
>      license = licenses.asl20;
> -    maintainers = [ maintainers.costrouc ];
> +    maintainers = with maintainers; [ costrouc ];

That maintainer is currently not that active and their are a lot of packages under the name. Maybe we should take some away?
