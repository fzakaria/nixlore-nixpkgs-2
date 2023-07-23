From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dbt: init at 1.5.3
Date: Sun, 23 Jul 2023 03:21:38 +0000
Message-ID: <243415.rc1271374516@nixpkgs.nixlore.dev>
In-Reply-To: <243415.rc1271331837@nixpkgs.nixlore.dev>
References: <243415@nixpkgs.nixlore.dev> <243415.rc1271331837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243415#discussion_r1271374516
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/minimal-snowplow-tracker/default.nix b/pkgs/development/python-modules/minimal-snowplow-tracker/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [
> +    "snowplow_tracker"
> +  ];
> +
> +  meta = with lib; {
> +    description = "A minimal snowplow event tracker for Python";

done
