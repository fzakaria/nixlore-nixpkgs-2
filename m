From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slides: init at 0.2.0
Date: Sun, 20 Jun 2021 15:22:00 +0000
Message-ID: <126299.rc654950780@nixpkgs.nixlore.dev>
In-Reply-To: <126299.patch.1ddb51fd01ee@nixpkgs.nixlore.dev>
References: <126299@nixpkgs.nixlore.dev> <126299.patch.1ddb51fd01ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126299#discussion_r654950780
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/slides/default.nix b/pkgs/applications/misc/slides/default.nix
> @@ -0,0 +1,34 @@
> +{ lib, buildGoModule, fetchFromGitHub, bash, go, python39, ruby }:

```suggestion
{ lib, buildGoModule, fetchFromGitHub, bash, go, python3, ruby }:
```
