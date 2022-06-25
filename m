From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hollywood: init at 1.22
Date: Sat, 25 Jun 2022 18:22:33 +0000
Message-ID: <178252.rc906711056@nixpkgs.nixlore.dev>
In-Reply-To: <178252.patch.2d66c91a51b6@nixpkgs.nixlore.dev>
References: <178252@nixpkgs.nixlore.dev> <178252.patch.2d66c91a51b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178252#discussion_r906711056
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hollywood/default.nix b/pkgs/applications/misc/hollywood/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +, libcaca
> +, newsboat
> +, rsstail
> +, w3m
> +, ticker
> +, tmux
> +}:
> +stdenv.mkDerivation {

```suggestion
}:

stdenv.mkDerivation {
```
