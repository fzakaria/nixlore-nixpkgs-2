From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.objax: 1.6.0 -> 1.7.0
Date: Fri, 15 Sep 2023 22:32:27 +0000
Message-ID: <255310.rc1327839595@nixpkgs.nixlore.dev>
In-Reply-To: <255310.patch.0eab4700b76b@nixpkgs.nixlore.dev>
References: <255310@nixpkgs.nixlore.dev> <255310.patch.0eab4700b76b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255310#discussion_r1327839595
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/objax/default.nix b/pkgs/development/python-modules/objax/default.nix
> @@ -12,13 +12,11 @@
> [...]
> +  version = "1.7.0";
>  
> -  src = fetchFromGitHub {
> -    owner = "google";
> -    repo = "objax";
> -    rev = "v${version}";
> -    hash = "sha256-/6tZxVDe/3C53Re14odU9VA3mKvSj9X3/xt6bHFLHwQ=";
> +  src = fetchPypi {

Let's file an issue about the git tag upstream and link to it in a code comment here
