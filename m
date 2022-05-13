From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cliam: init at 1.0.0
Date: Fri, 13 May 2022 09:06:19 +0000
Message-ID: <172361.rc872165509@nixpkgs.nixlore.dev>
In-Reply-To: <172361.rc869500444@nixpkgs.nixlore.dev>
References: <172361@nixpkgs.nixlore.dev> <172361.rc869500444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172361#discussion_r872165509
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/cliam/default.nix b/pkgs/tools/security/cliam/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    "-s -w"
> +    "-X github.com/securisec/cliam/cli/version.Version=${version}"
> +  ];
> +
> +  postInstall = ''
> +    mv $out/bin/cli $out/bin/$pname
> +  '';
> +

Added, thanks.
