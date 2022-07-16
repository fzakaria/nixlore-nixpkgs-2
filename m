From: "jocelynthode" <jocelynthode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] taxi: init at 6.1.1
Date: Sat, 16 Jul 2022 23:44:13 +0000
Message-ID: <179375.rc922749984@nixpkgs.nixlore.dev>
In-Reply-To: <179375.rc922711308@nixpkgs.nixlore.dev>
References: <179375@nixpkgs.nixlore.dev> <179375.rc922711308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179375#discussion_r922749984
X-GitHub-Login: jocelynthode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/taxi/default.nix b/pkgs/development/python-modules/taxi/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  src = fetchPypi {
> +    inherit version;
> +    pname = "taxi";
> +    sha256 = "b2562ed58bd6eae7896f4f8e48dbee9845cd2d452b26dd15c26f839b4864cb02";
> +  };
> +
> +  # No tests in pypy package
> +  doCheck = false;

Ok I'll improve this aspect and resubmit a PR. Thanks for tips.
