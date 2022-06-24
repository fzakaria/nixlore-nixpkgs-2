From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [22.05] runitor: 0.9.2 -> 0.10.1
Date: Fri, 24 Jun 2022 22:47:19 +0000
Message-ID: <178897.rc906464860@nixpkgs.nixlore.dev>
In-Reply-To: <178897.patch.9f832703fca7@nixpkgs.nixlore.dev>
References: <178897@nixpkgs.nixlore.dev> <178897.patch.9f832703fca7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178897#discussion_r906464860
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/runitor/default.nix b/pkgs/tools/system/runitor/default.nix
> @@ -1,30 +1,21 @@
> -{ lib, buildGoModule, fetchFromGitHub, testers, runitor }:
> +{ lib, buildGoModule, fetchFromGitHub, fetchpatch, testers, runitor }:

```suggestion
{ lib, buildGoModule, fetchFromGitHub, testers, runitor }:
```

`fetchpatch` does not seem to be used.
