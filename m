From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] fontbakery: init at 0.10.40
Date: Wed, 18 Oct 2023 20:29:44 +0000
Message-ID: <228099.rc1364500112@nixpkgs.nixlore.dev>
In-Reply-To: <228099.patch.a65c860ec5df@nixpkgs.nixlore.dev>
References: <228099@nixpkgs.nixlore.dev> <228099.patch.a65c860ec5df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228099#discussion_r1364500112
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/babelfont/default.nix b/pkgs/development/python-modules/babelfont/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  pname = "babelfont";
> +  version = "3.0.0";
> +
> +  # PyPI source tarballs omit tests, fetch from Github instead
> +  src = fetchFromGitHub {
> +    owner = "simoncozens";
> +    repo = pname;
> +    # 3.0.0 release was not tagged in git, this is the most likely commit:

I think 3.0.1 is tagged now.
