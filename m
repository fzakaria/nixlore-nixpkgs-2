From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flottbot: init at 0.11.0
Date: Mon, 07 Aug 2023 11:30:21 +0000
Message-ID: <229444.rc1285742456@nixpkgs.nixlore.dev>
In-Reply-To: <229444.patch.1f7b9b5cf3b2@nixpkgs.nixlore.dev>
References: <229444@nixpkgs.nixlore.dev> <229444.patch.1f7b9b5cf3b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229444#discussion_r1285742456
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/flottbot/default.nix b/pkgs/applications/networking/flottbot/default.nix
> @@ -0,0 +1,31 @@
> +{ lib, buildGoModule, fetchFromGitHub, nixosTests, nix-update-script }:

```suggestion
{ lib
, buildGoModule
, fetchFromGitHub
, nix-update-script
, nixosTests
}:
```
