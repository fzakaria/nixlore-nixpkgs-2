From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tubeup: unbreak
Date: Sat, 28 Nov 2020 16:07:30 +0000
Message-ID: <104222.rc532055787@nixpkgs.nixlore.dev>
In-Reply-To: <104222.rc526628492@nixpkgs.nixlore.dev>
References: <104222@nixpkgs.nixlore.dev> <104222.rc526628492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104222#discussion_r532055787
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/youtube-dlc/default.nix b/pkgs/development/python-modules/youtube-dlc/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  version = "2020.11.11.post3";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "WqoKpfvVPZrN+pW6s8JoApJusn5CXyPcg9VcsY8R0FM=";
> +  };
> +
> +  outputs = [ "out" "dev" ];

That's solved.
