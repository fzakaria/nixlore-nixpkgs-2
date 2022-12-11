From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.todoist-api-python: init at 2.0.2
Date: Sun, 11 Dec 2022 03:03:46 +0000
Message-ID: <205571.rc1045164267@nixpkgs.nixlore.dev>
In-Reply-To: <205571.patch.464e17c11cac@nixpkgs.nixlore.dev>
References: <205571@nixpkgs.nixlore.dev> <205571.patch.464e17c11cac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205571#discussion_r1045164267
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/todoist-api-python/default.nix b/pkgs/development/python-modules/todoist-api-python/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [
> +    "todoist_api_python"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Python library to support the Velbus home automation system";

Don't forget to update this.
