From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pista: init at 0.1.5-unstable-2023-02-20
Date: Tue, 15 Apr 2025 06:11:28 +0000
Message-ID: <184768.rc2043703811@nixpkgs.nixlore.dev>
In-Reply-To: <184768.patch.309a71c19492@nixpkgs.nixlore.dev>
References: <184768@nixpkgs.nixlore.dev> <184768.patch.309a71c19492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184768#discussion_r2043703811
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pista/package.nix b/pkgs/by-name/pi/pista/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  rustPlatform,
> +  darwin,
> +  zlib,
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "pista";
> +  version = "unstable-2023-02-20";

```suggestion
  version = "0.1.5-unstable-2023-02-20";
```
New policy, unstable versions should report the last stable version they are based on.
