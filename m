From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yamlpath: init at 3.6.3
Date: Tue, 30 Nov 2021 18:41:35 +0000
Message-ID: <147378.rc759562307@nixpkgs.nixlore.dev>
In-Reply-To: <147378@nixpkgs.nixlore.dev>
References: <147378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147378#discussion_r759562307
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yamlpath/default.nix b/pkgs/development/python-modules/yamlpath/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    sha256 = "4lLKMMsjVWbnfiaOzdBePOtOwPN8nui3Ux6e55YdGoo=";
> +  };
> +
> +  disabled = !isPy3k;
> +
> +  propagatedBuildInputs = [ pinned-ruamel-yaml ];
> +
> +  # Tests need more dependencies that are not in nixpkgs

Please list them.
