From: "arcayr" <arcayr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mitm6: init at 0.3.0
Date: Sat, 05 Aug 2023 17:52:18 +0000
Message-ID: <246382.rc1285096428@nixpkgs.nixlore.dev>
In-Reply-To: <246382.rc1284769940@nixpkgs.nixlore.dev>
References: <246382@nixpkgs.nixlore.dev> <246382.rc1284769940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246382#discussion_r1285096428
X-GitHub-Login: arcayr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/mitm6/default.nix b/pkgs/tools/security/mitm6/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  doCheck = false;
> +
> +  pythonImportsCheck = [
> +    "mitm6"
> +  ];
> +
> +  meta = with lib; {

Fixed as below, but could you please explain why? Only a few lines above I use 'with python;' and that appears to pass muster.
