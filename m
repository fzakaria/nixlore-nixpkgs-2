From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.yark: 1.2.3 -> 1.2.4
Date: Wed, 25 Jan 2023 05:24:30 +0000
Message-ID: <212533.rc1086216626@nixpkgs.nixlore.dev>
In-Reply-To: <212533.patch.73b53c5db724@nixpkgs.nixlore.dev>
References: <212533@nixpkgs.nixlore.dev> <212533.patch.73b53c5db724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212533#discussion_r1086216626
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yark/default.nix b/pkgs/development/python-modules/yark/default.nix
> @@ -1,26 +1,52 @@
> [...]
>  
> +  pythonImportsCheck = [ "yark" ];
> +
>    meta = with lib; {
>      description = "YouTube archiving made simple";
>      homepage = "https://github.com/Owez/yark";
>      license = licenses.mit;
> +    maintainers = [ ];

@MostAwesomeDude would you like to volunteer as a maintainer?
