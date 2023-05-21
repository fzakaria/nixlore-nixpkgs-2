From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clblast: init at 1.5.3
Date: Sun, 21 May 2023 03:12:00 +0000
Message-ID: <232897.rc1199688261@nixpkgs.nixlore.dev>
In-Reply-To: <232897.patch.fec45da9ca3a@nixpkgs.nixlore.dev>
References: <232897@nixpkgs.nixlore.dev> <232897.patch.fec45da9ca3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232897#discussion_r1199688261
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/clblast/default.nix b/pkgs/development/libraries/science/math/clblast/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "clblast";
> +  version = "1.5.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "CNugteren";
> +    repo = "CLBlast";
> +    rev = "${version}";

```suggestion
    rev = version;
```
or `rev = "refs/tags/${version}";`
