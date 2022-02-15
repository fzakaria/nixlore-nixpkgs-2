From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quick-lint-js: init at 2.1.9
Date: Tue, 15 Feb 2022 23:42:12 +0000
Message-ID: <160081.rc807410986@nixpkgs.nixlore.dev>
In-Reply-To: <160081.patch.fe1bcec6028e@nixpkgs.nixlore.dev>
References: <160081@nixpkgs.nixlore.dev> <160081.patch.fe1bcec6028e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160081#discussion_r807410986
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/quick-lint-js/default.nix b/pkgs/development/tools/quick-lint-js/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "quick-lint-js";
> +  version = "2.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "quick-lint";
> +    repo = "quick-lint-js";
> +    rev = "${version}";

```suggestion
    rev = version;
```
