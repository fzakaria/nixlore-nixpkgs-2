From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.speechbrain: init at 0.5.14
Date: Thu, 13 Jul 2023 21:16:34 +0000
Message-ID: <243290.rc1263061926@nixpkgs.nixlore.dev>
In-Reply-To: <243290.patch.435f37a824d0@nixpkgs.nixlore.dev>
References: <243290@nixpkgs.nixlore.dev> <243290.patch.435f37a824d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243290#discussion_r1263061926
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/speechbrain/default.nix b/pkgs/development/python-modules/speechbrain/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  version = "0.5.14";
> +  format = "pyproject";
> +
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "speechbrain";
> +    repo = pname;

```suggestion
    repo = "speechbrain";
```
