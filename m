From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Quake: init 0.3.0
Date: Tue, 28 Dec 2021 10:02:53 +0000
Message-ID: <152339.rc775825968@nixpkgs.nixlore.dev>
In-Reply-To: <152339.patch.4a578ce6595a@nixpkgs.nixlore.dev>
References: <152339@nixpkgs.nixlore.dev> <152339.patch.4a578ce6595a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152339#discussion_r775825968
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/inherd-quake/default.nix b/pkgs/applications/misc/inherd-quake/default.nix
> @@ -0,0 +1,38 @@
> +{ lib
> +, fetchFromGitHub
> +, rustPlatform
> +, pkg-config
> +, openssl
> +, stdenv
> +, darwin

```suggestion
, CoreServices
, Security
```
