From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgbackrest: init at 2.41
Date: Sat, 20 Aug 2022 16:36:13 +0000
Message-ID: <183465.rc950714863@nixpkgs.nixlore.dev>
In-Reply-To: <183465.patch.d72eb969b070@nixpkgs.nixlore.dev>
References: <183465@nixpkgs.nixlore.dev> <183465.patch.d72eb969b070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183465#discussion_r950714863
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/pgbackrest/default.nix b/pkgs/tools/backup/pgbackrest/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "pgbackrest";
> +  version = "2.40";
> +
> +  src = fetchFromGitHub {
> +    owner = "pgbackrest";
> +    repo = "pgbackrest";

```suggestion
    repo = pname;
```
