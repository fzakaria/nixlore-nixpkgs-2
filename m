From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pista: init at 0.1.5-unstable-2023-02-20
Date: Sat, 24 Aug 2024 20:29:44 +0000
Message-ID: <184768.rc1730124303@nixpkgs.nixlore.dev>
In-Reply-To: <184768.patch.309a71c19492@nixpkgs.nixlore.dev>
References: <184768@nixpkgs.nixlore.dev> <184768.patch.309a71c19492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184768#discussion_r1730124303
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pista/package.nix b/pkgs/by-name/pi/pista/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "pista";
> +  version = "378535f3e7e138110b6225616e0dc61066a5605a";
> +
> +  src = fetchFromGitHub {
> +    owner = "oppiliappan";
> +    repo = pname;
> +    rev = version;

```suggestion
    owner = "oppiliappan";
    repo = "pista";
    rev = "378535f3e7e138110b6225616e0dc61066a5605a";
```
