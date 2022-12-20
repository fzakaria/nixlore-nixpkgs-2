From: "edrex" <edrex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lswt: init at 1.0.4
Date: Tue, 20 Dec 2022 00:05:59 +0000
Message-ID: <158529.rc1052743355@nixpkgs.nixlore.dev>
In-Reply-To: <158529.rc1048966799@nixpkgs.nixlore.dev>
References: <158529@nixpkgs.nixlore.dev> <158529.rc1048966799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158529#discussion_r1052743355
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/lswt/default.nix b/pkgs/applications/misc/lswt/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  src = fetchFromSourcehut {
> +    owner = "~leon_plickat";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-Orwa7sV56AeznEcq/Xj5qj4PALMxq0CI+ZnXuY4JYE0=";
> +  };
> +

Good catch. I was trying to apply via the GH web UI that change got skipped. Fixed.
