From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nonicons: init at v0.0.16
Date: Mon, 28 Aug 2023 03:51:34 +0000
Message-ID: <214747.rc1306879572@nixpkgs.nixlore.dev>
In-Reply-To: <214747.patch.a45a61cd3603@nixpkgs.nixlore.dev>
References: <214747@nixpkgs.nixlore.dev> <214747.patch.a45a61cd3603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214747#discussion_r1306879572
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/nonicons/default.nix b/pkgs/data/fonts/nonicons/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +stdenvNoCC.mkDerivation rec {
> +  pname = "nonicons";
> +  version = "0.0.16";
> +
> +  src = fetchFromGitHub {
> +    owner = "yamatsum";
> +    repo = "nonicons";
> +    rev = "df0c8daa5d22dfef518264a243eb1fc99a10c10d";

It would be nice if upstream would make tagged releases so you could do:
```nix
    rev = "v${version}";
```
