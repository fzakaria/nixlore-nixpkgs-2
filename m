From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caffeine: init at 1.1.3
Date: Fri, 07 Jul 2023 16:41:00 +0000
Message-ID: <242089.rc1256115766@nixpkgs.nixlore.dev>
In-Reply-To: <242089.patch.51e063780d8f@nixpkgs.nixlore.dev>
References: <242089@nixpkgs.nixlore.dev> <242089.patch.51e063780d8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242089#discussion_r1256115766
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/caffeine/default.nix b/pkgs/tools/misc/caffeine/default.nix
> @@ -0,0 +1,35 @@
> +{ lib
> +, stdenvNoCC
> +, fetchurl
> +, undmg
> +}:
> +stdenvNoCC.mkDerivation (finalAttrs: {

```suggestion
}:

stdenvNoCC.mkDerivation (finalAttrs: {
```
