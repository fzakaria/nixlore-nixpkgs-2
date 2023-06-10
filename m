From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cannelloni: init at 1.1.0
Date: Sat, 10 Jun 2023 13:04:34 +0000
Message-ID: <222367.rc1225349897@nixpkgs.nixlore.dev>
In-Reply-To: <222367.patch.d9a45f203438@nixpkgs.nixlore.dev>
References: <222367@nixpkgs.nixlore.dev> <222367.patch.d9a45f203438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222367#discussion_r1225349897
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/cannelloni/default.nix b/pkgs/os-specific/linux/cannelloni/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "cannelloni";
> +  version = "1.1.0";
> +  src = fetchFromGitHub {
> +    owner = "mguentner";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "pAXHo9NCXMFKYcIJogytBiPkQE0nK6chU5TKiDNCKA8=";

```suggestion
    hash = "sha256-pAXHo9NCXMFKYcIJogytBiPkQE0nK6chU5TKiDNCKA8=";
```
