From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.dbt-core: init at 1.0.0
Date: Sat, 20 Nov 2021 19:20:39 +0000
Message-ID: <146767.rc753705530@nixpkgs.nixlore.dev>
In-Reply-To: <146767.patch.4e2ea650de8e@nixpkgs.nixlore.dev>
References: <146767@nixpkgs.nixlore.dev> <146767.patch.4e2ea650de8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146767#discussion_r753705530
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dbt/default.nix b/pkgs/development/python-modules/dbt/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +
> +  meta = with lib; {
> +    description = ''
> +      dbt (data build tool) is a command line tool that helps analysts and
> +      engineers transform data in their warehouse more effectively
> +    '';
> +    homepage = "https://pypi.python.org/pypi/dbt/";

I would suggest to actually point to upstream's repo (https://github.com/dbt-labs/dbt-core) or the documentation (https://docs.getdbt.com/docs/).
