From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coconut: init at 1.4.3
Date: Wed, 04 Nov 2020 00:38:44 +0000
Message-ID: <102675.rc517035062@nixpkgs.nixlore.dev>
In-Reply-To: <102675.r522970194@nixpkgs.nixlore.dev>
References: <102675@nixpkgs.nixlore.dev> <102675.r522970194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102675#discussion_r517035062
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cPyparsing/default.nix b/pkgs/development/python-modules/cPyparsing/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +
> +  buildInputs = [ cython ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/evhub/cpyparsing";
> +    description = "Cython PyParsing implementation";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ ];

Missing maintainers.
