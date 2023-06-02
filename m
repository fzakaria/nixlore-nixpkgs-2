From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tdom: init at 0.9.3
Date: Fri, 02 Jun 2023 19:29:33 +0000
Message-ID: <234163.rc1214747129@nixpkgs.nixlore.dev>
In-Reply-To: <234163.patch.beebc340b3b2@nixpkgs.nixlore.dev>
References: <234163@nixpkgs.nixlore.dev> <234163.patch.beebc340b3b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234163#discussion_r1214747129
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tdom/default.nix b/pkgs/development/libraries/tdom/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +tcl.mkTclDerivation {
> +  pname = "tdom";
> +  version = "0.9.3";
> +
> +  src = fetchfossil {
> +    url = "http://tdom.org";
> +    rev = "3eb60c75dad1df56";
> +    sha256 = "sha256-3Odqzlo9wEpbSQceHNaeceb6OSWtueSxyWxmfc7T1AY=";

```suggestion
    hash = "sha256-3Odqzlo9wEpbSQceHNaeceb6OSWtueSxyWxmfc7T1AY=";
```
