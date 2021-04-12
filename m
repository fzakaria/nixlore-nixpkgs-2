From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.woob: init at 3.0
Date: Mon, 12 Apr 2021 19:06:12 +0000
Message-ID: <119215.rc611883945@nixpkgs.nixlore.dev>
In-Reply-To: <119215.rc611633390@nixpkgs.nixlore.dev>
References: <119215@nixpkgs.nixlore.dev> <119215.rc611633390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119215#discussion_r611883945
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/woob/default.nix b/pkgs/development/python-modules/woob/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +    unidecode
> +  ] ++ lib.optionals isPy27 [ futures ];
> +
> +  checkPhase = ''
> +    nosetests
> +  '';
> +
> +  meta = {

fixed
