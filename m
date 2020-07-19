From: "pjjw" <pjjw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongodb: 4.0.12 -> 4.2.8
Date: Sun, 19 Jul 2020 21:00:44 +0000
Message-ID: <92719.rc456955122@nixpkgs.nixlore.dev>
In-Reply-To: <92719.rc456916513@nixpkgs.nixlore.dev>
References: <92719@nixpkgs.nixlore.dev> <92719.rc456916513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92719#discussion_r456955122
X-GitHub-Login: pjjw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cheetah3/default.nix b/pkgs/development/python-modules/cheetah3/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +    inherit pname version;
> +    sha256 = "ececc9ca7c58b9a86ce71eb95594c4619949e2a058d2a1af74c7ae8222515eb1";
> +  };
> +
> +  doCheck = false; # Circular dependency
> +
> +  meta = {
> +    homepage = http://www.cheetahtemplate.org/;

done
