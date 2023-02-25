From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.returns: init at 0.19.0
Date: Sat, 25 Feb 2023 01:43:13 +0000
Message-ID: <212049.rc1117843460@nixpkgs.nixlore.dev>
In-Reply-To: <212049.patch.cb28b010b1a3@nixpkgs.nixlore.dev>
References: <212049@nixpkgs.nixlore.dev> <212049.patch.cb28b010b1a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212049#discussion_r1117843460
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/returns/default.nix b/pkgs/development/python-modules/returns/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  ];
> +
> +  pytestFlagsArray = [ "--ignore=typesafety" ];
> +
> +  meta = with lib; {
> +    description = "Make your functions return something meaningful, typed, and safe!";
> +    homepage = "returns.rtfd.io";
> +    license = licenses.bsd2;

Don't forget to set `meta.maintainers`.
