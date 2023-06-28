From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.alexapy: init at 1.26.8
Date: Wed, 28 Jun 2023 16:37:59 +0000
Message-ID: <240282.rc1245489104@nixpkgs.nixlore.dev>
In-Reply-To: <240282.patch.df47c2b62090@nixpkgs.nixlore.dev>
References: <240282@nixpkgs.nixlore.dev> <240282.patch.df47c2b62090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240282#discussion_r1245489104
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/alexapy/default.nix b/pkgs/development/python-modules/alexapy/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Python Package for controlling Alexa devices (echo dot, etc) programmatically";
> +    homepage = "https://gitlab.com/keatontaylor/alexapy";
> +    changelog = "https://gitlab.com/keatontaylor/alexapy/-/blob/${src.rev}/CHANGELOG.md";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ ];

No desire to be a maintainer? :)
