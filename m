From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metapixel: init at 1.0.2
Date: Sun, 17 Jan 2021 13:07:59 +0000
Message-ID: <109567.rc559179215@nixpkgs.nixlore.dev>
In-Reply-To: <109567.patch.a67d49dfefc9@nixpkgs.nixlore.dev>
References: <109567@nixpkgs.nixlore.dev> <109567.patch.a67d49dfefc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109567#discussion_r559179215
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/metapixel/default.nix b/pkgs/tools/graphics/metapixel/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +stdenv.mkDerivation {
> +  pname = "metapixel";
> +  version = "1.0.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "schani";
> +    repo = "metapixel";

```suggestion
    repo = pname;
```
