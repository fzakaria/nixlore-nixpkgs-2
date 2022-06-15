From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hpccm: init at 22.5.0
Date: Wed, 15 Jun 2022 13:58:34 +0000
Message-ID: <177669.rc898019858@nixpkgs.nixlore.dev>
In-Reply-To: <177669.rc897396658@nixpkgs.nixlore.dev>
References: <177669@nixpkgs.nixlore.dev> <177669.rc897396658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177669#discussion_r898019858
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/archspec/default.nix b/pkgs/development/python-modules/archspec/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  propagatedBuildInputs = [ click six ];
> +  checkInputs = [ pytestCheckHook jsonschema ];
> +
> +  pythonImportsCheck = [ "archspec" ];
> +
> +  meta = with lib; {
> +    description = "A library for detecting, labeling, and reasoning about microarchitectures";
> +    homepage = "archspec.readthedocs.io/";

Thank you for the review as always @SuperSandro2000 , I really appreciate it. 

Done!
