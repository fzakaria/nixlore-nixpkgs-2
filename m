From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixpacks: init at 0.1.7
Date: Tue, 05 Jul 2022 15:41:31 +0000
Message-ID: <179932.rc913942809@nixpkgs.nixlore.dev>
In-Reply-To: <179932.patch.9397747a369f@nixpkgs.nixlore.dev>
References: <179932@nixpkgs.nixlore.dev> <179932.patch.9397747a369f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179932#discussion_r913942809
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/nixpacks/default.nix b/pkgs/applications/virtualization/nixpacks/default.nix
> @@ -0,0 +1,28 @@
> +{ lib, rustPlatform, fetchFromGitHub, clippy }:

```suggestion
{ lib, rustPlatform, fetchFromGitHub }:
```
