From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lswt: init at 1.0.4
Date: Sat, 03 Dec 2022 07:36:27 +0000
Message-ID: <158529.rc1038744702@nixpkgs.nixlore.dev>
In-Reply-To: <158529.patch.8ef43c6cf9ad@nixpkgs.nixlore.dev>
References: <158529@nixpkgs.nixlore.dev> <158529.patch.8ef43c6cf9ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158529#discussion_r1038744702
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/lswt/default.nix b/pkgs/applications/misc/lswt/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  buildInputs = [ wayland ];
> +
> +  src = fetchFromSourcehut {
> +    owner = "~leon_plickat";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-Orwa7sV56AeznEcq/Xj5qj4PALMxq0CI+ZnXuY4JYE0=";

nit
```suggestion
    hash = "sha256-Orwa7sV56AeznEcq/Xj5qj4PALMxq0CI+ZnXuY4JYE0=";
```
