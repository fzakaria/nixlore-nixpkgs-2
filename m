From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wapiti: init at 3.0.4
Date: Tue, 30 Mar 2021 08:47:38 +0000
Message-ID: <117984.rc603903581@nixpkgs.nixlore.dev>
In-Reply-To: <117984.patch.be91fea7b7fa@nixpkgs.nixlore.dev>
References: <117984@nixpkgs.nixlore.dev> <117984.patch.be91fea7b7fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117984#discussion_r603903581
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/wapiti/default.nix b/pkgs/tools/security/wapiti/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +    beautifulsoup4
> +    tld
> +    yaswfp
> +    Mako
> +    pysocks
> +    markupsafe
> +    six
> +    importlib-metadata

This shouldn't be required in 3.9 anymore.
