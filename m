From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.roundrobin: init at 0.0.4
Date: Thu, 04 Aug 2022 04:29:47 +0000
Message-ID: <185087.rc937336216@nixpkgs.nixlore.dev>
In-Reply-To: <185087.patch.e5c9af7d1164@nixpkgs.nixlore.dev>
References: <185087@nixpkgs.nixlore.dev> <185087.patch.e5c9af7d1164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185087#discussion_r937336216
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/roundrobin/default.nix b/pkgs/development/python-modules/roundrobin/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "linnik";
> +    repo = pname;
> +    rev = "5a5b34f2cd3ab8aa6d4135b31ab512b2d9338c19";
> +    sha256 = "sha256-h+GcsHM0D4uBMcOng6mioC5o5AWbegiGqGYtuPoduM4=";
> +  };
> +

Can you add an additional pythonImportsCheco here?
