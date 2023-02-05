From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yarn-berry: init at 3.4.1
Date: Sun, 05 Feb 2023 08:01:57 +0000
Message-ID: <214699.rc1096639941@nixpkgs.nixlore.dev>
In-Reply-To: <214699.patch.26248c58506f@nixpkgs.nixlore.dev>
References: <214699@nixpkgs.nixlore.dev> <214699.patch.26248c58506f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214699#discussion_r1096639941
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yarn-berry/default.nix b/pkgs/development/tools/yarn-berry/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  name = "yarn-berry";
> +  version = "3.4.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "yarnpkg";
> +    repo = "berry";
> +    rev = "@yarnpkg/cli/${version}";
> +    sha256 = "sha256-eBBB/F+mnGi93Qf23xgt306/ogoV76RXOM90O14u5Tw=";

```suggestion
    hash = "sha256-eBBB/F+mnGi93Qf23xgt306/ogoV76RXOM90O14u5Tw=";
```
