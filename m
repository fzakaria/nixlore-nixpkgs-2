From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Xtreme-Download-Manager: init at 7.2.11
Date: Mon, 31 Aug 2020 23:44:35 +0000
Message-ID: <96861.rc480476232@nixpkgs.nixlore.dev>
In-Reply-To: <96861.patch.b0ec1de8f647@nixpkgs.nixlore.dev>
References: <96861@nixpkgs.nixlore.dev> <96861.patch.b0ec1de8f647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96861#discussion_r480476232
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/xtreme-download-manager/default.nix b/pkgs/applications/networking/xtreme-download-manager/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +, maven
> +, makeWrapper
> +}:
> +
> +let
> +  mvn2nix = import
> +    (fetchTarball "https://github.com/fzakaria/mvn2nix/archive/master.tar.gz")
> +    { };

this isn't a stable url
