From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.apache-airflow: 1.10.5 -> 2.1.1
Date: Tue, 29 Jun 2021 21:55:32 +0000
Message-ID: <128632.rc660990692@nixpkgs.nixlore.dev>
In-Reply-To: <128632.patch.e6a4acc6ad48@nixpkgs.nixlore.dev>
References: <128632@nixpkgs.nixlore.dev> <128632.patch.e6a4acc6ad48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128632#discussion_r660990692
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/marshmallow-oneofschema/default.nix b/pkgs/development/python-modules/marshmallow-oneofschema/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  meta = with lib; {
> +    homepage = "https://github.com/marshmallow-code/marshmallow-oneofschema";
> +    description = "Marshmallow library extension that allows schema (de)multiplexing";
> +    license = licenses.mit;
> +    maintainers = [ maintainers.ivan-tkatchev ];
> +  };
> +}
> +

One final new line to much.
