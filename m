From: "arcayr" <arcayr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mitm6: init at 0.3.0
Date: Sun, 06 Aug 2023 09:45:01 +0000
Message-ID: <246382.rc1285185324@nixpkgs.nixlore.dev>
In-Reply-To: <246382.rc1285097286@nixpkgs.nixlore.dev>
References: <246382@nixpkgs.nixlore.dev> <246382.rc1285097286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246382#discussion_r1285185324
X-GitHub-Login: arcayr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/mitm6/default.nix b/pkgs/tools/security/mitm6/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  format = "setuptools";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-g+eFcJdgP7CQ6ntN17guJa4LdkGIb91mr/NKRPIukP8=";
> +  };
> +
> +  propagatedBuildInputs = with python3.pkgs; [

The template I used for mitm6 is actually just this: https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/security/responder/default.nix

@fabaff may be able to provide insight.
