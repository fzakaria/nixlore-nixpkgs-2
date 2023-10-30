From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mathmod: init at 11.1-unstable-2024-01-26
Date: Mon, 30 Oct 2023 10:06:07 +0000
Message-ID: <254623.rc1375960096@nixpkgs.nixlore.dev>
In-Reply-To: <254623.patch.24d00917fb54@nixpkgs.nixlore.dev>
References: <254623@nixpkgs.nixlore.dev> <254623.patch.24d00917fb54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254623#discussion_r1375960096
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/mathmod/default.nix b/pkgs/applications/science/math/mathmod/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +, fetchFromGitHub
> +, substituteAll
> +, qmake
> +}:
> +
> +mkDerivation {
> +  pname = "mathmod";
> +  version = "12.0-dev-2023-09-07";

```suggestion
  version = "unstable-2023-09-07";
```
