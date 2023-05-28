From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bkt: init at version 0.6.1
Date: Sun, 28 May 2023 18:12:31 +0000
Message-ID: <218803.rc1208616677@nixpkgs.nixlore.dev>
In-Reply-To: <218803.patch.f5c317d5ac5e@nixpkgs.nixlore.dev>
References: <218803@nixpkgs.nixlore.dev> <218803.patch.f5c317d5ac5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218803#discussion_r1208616677
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bkt/default.nix b/pkgs/tools/misc/bkt/default.nix
> @@ -0,0 +1,25 @@
> +{ rustPlatform
> +, fetchFromGitHub
> +, lib
> +}: rustPlatform.buildRustPackage rec {

```suggestion
}:

rustPlatform.buildRustPackage rec {
```
