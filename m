From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openra: 20190314 -> 20230225
Date: Wed, 17 May 2023 15:07:18 +0000
Message-ID: <220888.rc1196672722@nixpkgs.nixlore.dev>
In-Reply-To: <220888.patch.af314cf59af8@nixpkgs.nixlore.dev>
References: <220888@nixpkgs.nixlore.dev> <220888.patch.af314cf59af8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220888#discussion_r1196672722
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openra/engines/release/default.nix b/pkgs/games/openra/engines/release/default.nix
> @@ -0,0 +1,14 @@
> [...]
> +
> +rec {
> +  name = "release";
> +  version = "20230225";
> +  src = fetchFromGitHub {
> +    owner = "OpenRA";
> +    repo = "OpenRA";
> +    rev = "${name}-${version}";

```suggestion
    rev = "release-${version}";
```
