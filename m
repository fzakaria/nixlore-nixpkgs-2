From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pista: init at 0.1.5-unstable-2023-02-20
Date: Fri, 19 Aug 2022 22:43:13 +0000
Message-ID: <184768.rc950594942@nixpkgs.nixlore.dev>
In-Reply-To: <184768.r1079405291@nixpkgs.nixlore.dev>
References: <184768@nixpkgs.nixlore.dev> <184768.r1079405291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184768#discussion_r950594942
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/pista/default.nix b/pkgs/misc/pista/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "pista";
> +  version = "e426ee675844c90bea285b4bc8ec9a2cc5c3b4ef";
> +
> +  src = fetchFromGitHub {
> +    owner = "nerdypepper";
> +    repo = pname;
> +    rev = version;

```suggestion
    rev = "e426ee675844c90bea285b4bc8ec9a2cc5c3b4ef";
```
