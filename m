From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cronie: init at 1.5.5
Date: Mon, 18 Jan 2021 19:22:19 +0000
Message-ID: <106991.rc559759609@nixpkgs.nixlore.dev>
In-Reply-To: <106991.patch.a314ad728c12@nixpkgs.nixlore.dev>
References: <106991@nixpkgs.nixlore.dev> <106991.patch.a314ad728c12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106991#discussion_r559759609
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/cronie/default.nix b/pkgs/tools/system/cronie/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +  version = "1.5.5";
> +
> +  src = fetchurl {
> +    url = "https://github.com/cronie-crond/cronie/releases/download/cronie-${version}/cronie-${version}.tar.gz";
> +    sha256 = "1b0ffbjxmpf0yyfrympfc2qidzsmk55p8m0q50il6m750nawfd5y";
> +  };
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
