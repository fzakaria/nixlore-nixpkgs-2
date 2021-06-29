From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flat-remix-gnome: init at 20210623
Date: Tue, 29 Jun 2021 15:42:08 +0000
Message-ID: <128278.rc660743799@nixpkgs.nixlore.dev>
In-Reply-To: <128278.patch.d100db04d441@nixpkgs.nixlore.dev>
References: <128278@nixpkgs.nixlore.dev> <128278.patch.d100db04d441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128278#discussion_r660743799
X-GitHub-Login: jonringer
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

doesn't glib need to be in buildInputs if there's compiled schemas?

cc @jtojnar
