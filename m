From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teip: init at 1.2.1
Date: Wed, 29 Jul 2020 08:19:09 +0000
Message-ID: <94094.rc462122980@nixpkgs.nixlore.dev>
In-Reply-To: <94094.patch.cbb5cbd8b28f@nixpkgs.nixlore.dev>
References: <94094@nixpkgs.nixlore.dev> <94094.patch.cbb5cbd8b28f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94094#discussion_r462122980
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/teip/default.nix b/pkgs/tools/misc/teip/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "teip";
> +  version = "1.2.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "greymd";
> +    repo = "teip";
> +    rev = "52b7a8b4a6cbf354a3620936cec7add257e2f483";

```suggestion
    rev = "v${version}";
```
