From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emilua: init at 0.4.3
Date: Sat, 02 Sep 2023 12:00:42 +0000
Message-ID: <252781.rc1313815362@nixpkgs.nixlore.dev>
In-Reply-To: <252781.patch.320c62e840c4@nixpkgs.nixlore.dev>
References: <252781@nixpkgs.nixlore.dev> <252781.patch.320c62e840c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252781#discussion_r1313815362
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/emilua/default.nix b/pkgs/development/interpreters/emilua/default.nix
> @@ -0,0 +1,114 @@
> [...]
> +
> +let
> +  emilua-http-wrap = fetchFromGitHub {
> +      owner = "BoostGSoC14";
> +      repo = "boost.http";
> +      rev = "93ae527c89ffc517862e1f5f54c8a257278f1195";
> +      name = "emilua-http";
> +      sha256 = "MN29YwkTi0TJ2V+vRI9nUIxvJKsG+j3nT3o0yQB3p0o=";

```suggestion
      hash = "sha256-MN29YwkTi0TJ2V+vRI9nUIxvJKsG+j3nT3o0yQB3p0o=";
```
