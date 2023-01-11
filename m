From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smlfmt: init at 1.0.0
Date: Wed, 11 Jan 2023 22:25:01 +0000
Message-ID: <210163.rc1067516554@nixpkgs.nixlore.dev>
In-Reply-To: <210163.patch.04bbb6fb78fb@nixpkgs.nixlore.dev>
References: <210163@nixpkgs.nixlore.dev> <210163.patch.04bbb6fb78fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210163#discussion_r1067516554
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/smlfmt/default.nix b/pkgs/development/tools/smlfmt/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp smlfmt $out/bin/
> +  '';
> +
> +  meta = {

Please add `meta.homepage`
