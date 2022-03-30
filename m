From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.markupsafe: 2.1.0 -> 2.1.1; python3Packages.jinja2: 3.0.3 -> 3.1.1
Date: Wed, 30 Mar 2022 20:11:38 +0000
Message-ID: <164269.rc838925384@nixpkgs.nixlore.dev>
In-Reply-To: <164269.rc837965661@nixpkgs.nixlore.dev>
References: <164269@nixpkgs.nixlore.dev> <164269.rc837965661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164269#discussion_r838925384
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jinja2/default.nix b/pkgs/development/python-modules/jinja2/default.nix
> @@ -10,12 +10,12 @@
> [...]
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "611bb273cd68f3b993fabdc4064fc858c5b47a973cb5aa7999ec1ba405c87cd7";
> +    sha256 = "sha256-ZAvtS7UBy9FxlLPKzh3CEm9bYZzwaKcmuYGSoP3nSuk=";
>    };
>  
>    propagatedBuildInputs = [

I'll drop that when someone confirms this works on python3 i686-linux. It doesn't hurt us to leave it as is now.
