From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.deepl: init at 1.13.0
Date: Fri, 07 Apr 2023 13:38:34 +0000
Message-ID: <216937.rc1160707998@nixpkgs.nixlore.dev>
In-Reply-To: <216937.patch.01fbc66669f8@nixpkgs.nixlore.dev>
References: <216937@nixpkgs.nixlore.dev> <216937.patch.01fbc66669f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216937#discussion_r1160707998
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deepl/default.nix b/pkgs/development/python-modules/deepl/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    poetry-core
> +  ];
> +
> +  propagatedBuildInputs = [
> +    requests

Should we add the optional `keyring` dependency too? It seems to work as-is but it might be nice to have for some people
