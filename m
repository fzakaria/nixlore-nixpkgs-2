From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlfluff: init at 0.6.0a2
Date: Thu, 03 Jun 2021 14:47:48 +0000
Message-ID: <125290.rc644859347@nixpkgs.nixlore.dev>
In-Reply-To: <125290.patch.27ecd47c5b6a@nixpkgs.nixlore.dev>
References: <125290@nixpkgs.nixlore.dev> <125290.patch.27ecd47c5b6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125290#discussion_r644859347
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/sqlfluff/default.nix b/pkgs/development/tools/database/sqlfluff/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    oyaml
> +    pathspec
> +    pytest
> +    tblib
> +    toml
> +  ] ++ lib.optionals (pythonOlder "3.7") [
> +    dataclasses
> +  ] ++ lib.optionals (pythonOlder "3.9") [

I think we only need this when it is under pythonPackages.
