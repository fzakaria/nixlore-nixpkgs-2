From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zthrottle: init
Date: Thu, 27 May 2021 01:46:40 +0000
Message-ID: <124523.rc640231672@nixpkgs.nixlore.dev>
In-Reply-To: <124523.patch.4fc765ed03ea@nixpkgs.nixlore.dev>
References: <124523@nixpkgs.nixlore.dev> <124523.patch.4fc765ed03ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124523#discussion_r640231672
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/zthrottle/default.nix b/pkgs/tools/misc/zthrottle/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  installPhase = ''
> +    install -D zthrottle $out/bin/zthrottle
> +  '';
> +
> +  meta = with lib; {
> +    description =
> +      "A program that throttles a pipeline, only letting a line through at most every $1 seconds.";

```suggestion
    description = "A program that throttles a pipeline, only letting a line through at most every $1 seconds";
```
