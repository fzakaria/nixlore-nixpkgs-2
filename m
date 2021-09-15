From: "charlieshanley" <charlieshanley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] update blink and add related tool sipclients3
Date: Wed, 15 Sep 2021 15:02:47 +0000
Message-ID: <136924.rc709279255@nixpkgs.nixlore.dev>
In-Reply-To: <136924.rc706661951@nixpkgs.nixlore.dev>
References: <136924@nixpkgs.nixlore.dev> <136924.rc706661951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136924#discussion_r709279255
X-GitHub-Login: charlieshanley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python3-sipsimple/default.nix b/pkgs/development/python-modules/python3-sipsimple/default.nix
> @@ -0,0 +1,130 @@
> [...]
> +  version = "5.2.6";
> +
> +  src =
> +    fetchFromGitHub {
> +      name = pname;
> +      owner = "AGProjects";
> +      repo = "python3-sipsimple";
> +      rev = "8271220956f7d76ed467398329530efa4546666a";

A tag was added.
