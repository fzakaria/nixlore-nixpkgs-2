From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.django-user-agents: init at 0.4.0
Date: Mon, 31 Aug 2020 20:03:18 +0000
Message-ID: <96866.rc480368376@nixpkgs.nixlore.dev>
In-Reply-To: <96866.patch.ea23eb509bd6@nixpkgs.nixlore.dev>
References: <96866@nixpkgs.nixlore.dev> <96866.patch.ea23eb509bd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96866#discussion_r480368376
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -563,6 +563,8 @@ in {
>  
>    django-sesame = callPackage ../development/python-modules/django-sesame { };
>  
> +  django-user-agents = callPackage ../development/python-modules/django-user-agents { };
> +

please sort and rebase on top of latest master
