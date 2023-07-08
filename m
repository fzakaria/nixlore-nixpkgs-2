From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pyload-ng: init at 0.5.0b3.dev72
Date: Sat, 08 Jul 2023 22:59:42 +0000
Message-ID: <242260.rc1257383674@nixpkgs.nixlore.dev>
In-Reply-To: <242260.patch.1b2023cec0d2@nixpkgs.nixlore.dev>
References: <242260@nixpkgs.nixlore.dev> <242260.patch.1b2023cec0d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242260#discussion_r1257383674
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/pyload-ng/default.nix b/pkgs/applications/networking/pyload-ng/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    flask-compress
> +    flask-babel
> +    flask-caching
> +  ];
> +
> +  passthru.optional-dependencies = {
> +    plugins = with python3.pkgs; [
> +      beautifulsoup4 # for some plugins

Same.
