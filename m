From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pleroma-bot: init at 0.8.6
Date: Mon, 01 Mar 2021 12:25:37 +0000
Message-ID: <114670.rc584670137@nixpkgs.nixlore.dev>
In-Reply-To: <114670.patch.14b60caa6eba@nixpkgs.nixlore.dev>
References: <114670@nixpkgs.nixlore.dev> <114670.patch.14b60caa6eba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114670#discussion_r584670137
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pleroma-bot/default.nix b/pkgs/development/python-modules/pleroma-bot/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "pleroma-bot";
> +  version = "0.8.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "robertoszek";
> +    repo = "pleroma-bot";
> +    rev = "0.8.6";

```suggestion
    rev = version;
```
