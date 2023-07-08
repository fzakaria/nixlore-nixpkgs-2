From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yas: init at 7.1.0
Date: Sat, 08 Jul 2023 22:34:03 +0000
Message-ID: <242230.rc1257381836@nixpkgs.nixlore.dev>
In-Reply-To: <242230.patch.0af40b8ad7d0@nixpkgs.nixlore.dev>
References: <242230@nixpkgs.nixlore.dev> <242230.patch.0af40b8ad7d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242230#discussion_r1257381836
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/yas/default.nix b/pkgs/development/libraries/yas/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "yas";
> +  version = "7.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "niXman";
> +    repo = pname;

```suggestion
    repo = "yas";
```
