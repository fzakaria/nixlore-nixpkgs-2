From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protonmail-bridge: 3.0.18 -> 3.0.21
Date: Tue, 28 Mar 2023 09:21:49 +0000
Message-ID: <221297.rc1150290730@nixpkgs.nixlore.dev>
In-Reply-To: <221297.patch.c492acd865a2@nixpkgs.nixlore.dev>
References: <221297@nixpkgs.nixlore.dev> <221297.patch.c492acd865a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221297#discussion_r1150290730
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -134,7 +134,7 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - The [services.wordpress.sites.&lt;name&gt;.plugins](#opt-services.wordpress.sites._name_.plugins) and [services.wordpress.sites.&lt;name&gt;.themes](#opt-services.wordpress.sites._name_.themes) options have been converted from sets to attribute sets to allow for consumers to specify explicit install paths via attribute name.
>  
> -- `protonmail-bridge` package has been updated to v3.0 and the CLI executable is now named bridge instead of protonmail-bridge to be more in line with upstream.
> +- `protonmail-bridge` package has been updated to v3.0.

```suggestion
- `protonmail-bridge` package has been updated to major version 3.
```
