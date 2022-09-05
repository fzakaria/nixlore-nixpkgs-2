From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dippi: init at 4.0.0
Date: Mon, 05 Sep 2022 05:31:58 +0000
Message-ID: <176888.rc962490511@nixpkgs.nixlore.dev>
In-Reply-To: <176888.patch.684782e874bc@nixpkgs.nixlore.dev>
References: <176888@nixpkgs.nixlore.dev> <176888.patch.684782e874bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176888#discussion_r962490511
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/dippi/default.nix b/pkgs/tools/graphics/dippi/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "dippi";
> +  version = "3.1.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "cassidyjames";
> +    repo = "dippi";
> +    rev = "${version}";

```suggestion
    rev = version;
```
