From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] latte-integrale: init at 1.7.6
Date: Sat, 10 Sep 2022 18:18:00 +0000
Message-ID: <190683.rc967686327@nixpkgs.nixlore.dev>
In-Reply-To: <190683.patch.0d6a57de834f@nixpkgs.nixlore.dev>
References: <190683@nixpkgs.nixlore.dev> <190683.patch.0d6a57de834f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190683#discussion_r967686327
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/latte-integrale/default.nix b/pkgs/development/libraries/science/math/latte-integrale/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    (fetchpatch {
> +      url = "https://github.com/latte-int/latte/commit/6dbf7f07d5c9e1f3afe793f782d191d4465088ae.patch";
> +      excludes = [ "code/latte/sqlite/IntegrationDB.h" ];
> +      sha256 = "sha256-i7c11y54OLuJ0m7PBnhEoAzJzxC842JU7A6TOtTz06k=";
> +    })
> +  ];
> +
> +  nativeBuildInputs = [

```suggestion
  buildInputs = [
```
