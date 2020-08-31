From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] robotframework: Add unit tests and optional dependencies
Date: Mon, 31 Aug 2020 23:26:28 +0000
Message-ID: <96873.rc480470783@nixpkgs.nixlore.dev>
In-Reply-To: <96873@nixpkgs.nixlore.dev>
References: <96873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96873#discussion_r480470783
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6017,6 +6017,8 @@ in {
>  
>    robomachine = callPackage ../development/python-modules/robomachine { };
>  
> +  pabot = callPackage ../development/python-modules/pabot { };
> +

please sort this alphabetically
