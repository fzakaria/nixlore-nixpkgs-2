From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.asf_search: init at 3.0.6
Date: Fri, 25 Feb 2022 10:55:55 +0000
Message-ID: <157504.rc814672793@nixpkgs.nixlore.dev>
In-Reply-To: <157504.patch.d44e826f05a6@nixpkgs.nixlore.dev>
References: <157504@nixpkgs.nixlore.dev> <157504.patch.d44e826f05a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157504#discussion_r814672793
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/asf-search/default.nix b/pkgs/development/python-modules/asf-search/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "asfadmin";
> +    repo = "Discovery-${pname}";
> +    rev = "v${version}";
> +    sha256 = "1jzah2l1db1p2mv59w9qf0x3a9hk6s5rzy0jnp2smsddvyxfwcyn";
> +  };
> +
> +  doCheck = false;

Can we execute the [tests](https://github.com/asfadmin/Discovery-asf_search/tree/master/tests)?
