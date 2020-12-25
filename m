From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] checkov: init at 1.0.674
Date: Fri, 25 Dec 2020 23:22:29 +0000
Message-ID: <107028.rc548921331@nixpkgs.nixlore.dev>
In-Reply-To: <107028.patch.90b522e0c693@nixpkgs.nixlore.dev>
References: <107028@nixpkgs.nixlore.dev> <107028.patch.90b522e0c693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107028#discussion_r548921331
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bc-python-hcl2/default.nix b/pkgs/development/python-modules/bc-python-hcl2/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "VZhI1oJ2EDZGyz3iI6/KYvJq4BGafzR+rcSgHqlUDrA=";
> +  };
> +
> +  propagatedBuildInputs =  [
> +    lark-parser
> +    nose

I this required at runtime?
