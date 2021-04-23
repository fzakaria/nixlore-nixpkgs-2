From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hunter: init at 1.3.5
Date: Fri, 23 Apr 2021 03:01:02 +0000
Message-ID: <120084.rc618906366@nixpkgs.nixlore.dev>
In-Reply-To: <120084.patch.c14752e34573@nixpkgs.nixlore.dev>
References: <120084@nixpkgs.nixlore.dev> <120084.patch.c14752e34573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120084#discussion_r618906366
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hunter/default.nix b/pkgs/applications/misc/hunter/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "hunter";
> +  version = "1.3.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "06kellyjac";

```suggestion
    owner = "rabite0";
```
