From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.mongoquery: init at 1.4.2
Date: Fri, 06 Jan 2023 15:56:45 +0000
Message-ID: <207444.rc1063558252@nixpkgs.nixlore.dev>
In-Reply-To: <207444.patch.7b89c42e5aff@nixpkgs.nixlore.dev>
References: <207444@nixpkgs.nixlore.dev> <207444.patch.7b89c42e5aff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207444#discussion_r1063558252
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mongoquery/default.nix b/pkgs/development/python-modules/mongoquery/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    inherit pname version;
> +    sha256 = "bd19fc465f0aa9feb3070f144fde41fc68cf28ea32dd3b7565f7df3ab6fc0ac2";
> +  };
> +
> +  propagatedBuildInputs = [
> +    six
> +  ];
> +

checkInputs are missing
