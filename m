From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oregano: init at 0.84.43
Date: Tue, 05 Nov 2024 15:00:04 +0000
Message-ID: <237470.rc1829510700@nixpkgs.nixlore.dev>
In-Reply-To: <237470.r2415889828@nixpkgs.nixlore.dev>
References: <237470@nixpkgs.nixlore.dev> <237470.r2415889828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237470#discussion_r1829510700
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/oregano/default.nix b/pkgs/applications/science/electronics/oregano/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +, intltool
> +, libxml2
> +, lib
> +, makeWrapper
> +, ngspice
> +, perl
> +, pkg-config
> +, python3

```suggestion
, python310
```
Doesn't work with later versions.
