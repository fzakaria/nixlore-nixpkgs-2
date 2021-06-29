From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flat-remix-gnome: init at 20210623
Date: Tue, 29 Jun 2021 17:10:35 +0000
Message-ID: <128278.rc660810938@nixpkgs.nixlore.dev>
In-Reply-To: <128278.rc660743799@nixpkgs.nixlore.dev>
References: <128278@nixpkgs.nixlore.dev> <128278.rc660743799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128278#discussion_r660810938
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/flat-remix-gnome/default.nix b/pkgs/data/themes/flat-remix-gnome/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "daniruiz";
> +    repo = pname;
> +    rev = version;
> +    hash = "sha256-FKsbAvjhXb2ipe3XqACM6OwGYwbBbzvDjsUQYCIQ8NM=";
> +  };
> +
> +  nativeBuildInputs = [ glib ];

No, `glib-compile-schemas` is just a build time dependency. And so is the setup hook.
