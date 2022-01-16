From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mutmut: init at 2.2.0
Date: Sun, 16 Jan 2022 16:13:54 +0000
Message-ID: <155234.rc785463523@nixpkgs.nixlore.dev>
In-Reply-To: <155234.patch.4326ef50cfee@nixpkgs.nixlore.dev>
References: <155234@nixpkgs.nixlore.dev> <155234.patch.4326ef50cfee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155234#discussion_r785463523
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mutmut/default.nix b/pkgs/development/python-modules/mutmut/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    sed -i 's/junit-xml==1.8/junit-xml==1.9/' requirements.txt
> +  '';
> +
> +  disabled = pythonOlder "3.7";
> +
> +  doCheck = false;
> +
> +  propagatedBuildInputs = [ click glob2 parso pony junit-xml ];

I guess that this requires #155230 for Python 3.10 too.
