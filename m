From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cliam: init at 1.0.0
Date: Fri, 13 May 2022 09:03:03 +0000
Message-ID: <172361.rc872162710@nixpkgs.nixlore.dev>
In-Reply-To: <172361.rc869497464@nixpkgs.nixlore.dev>
References: <172361@nixpkgs.nixlore.dev> <172361.rc869497464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172361#discussion_r872162710
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/cliam/default.nix b/pkgs/tools/security/cliam/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  ldflags = [
> +    "-s -w"
> +    "-X github.com/securisec/cliam/cli/version.Version=${version}"
> +  ];
> +
> +  postInstall = ''
> +    mv $out/bin/cli $out/bin/$pname
> +  '';

Thanks, updated.
