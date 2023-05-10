From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] espanso: 0.7.3 -> 2.1.8
Date: Wed, 10 May 2023 14:03:09 +0000
Message-ID: <231062.rc1189962657@nixpkgs.nixlore.dev>
In-Reply-To: <231062.patch.5762a20a253e@nixpkgs.nixlore.dev>
References: <231062@nixpkgs.nixlore.dev> <231062.patch.5762a20a253e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231062#discussion_r1189962657
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -292,6 +292,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - The `pict-rs` package was updated from an 0.3 alpha release to 0.3 stable, and related environment variables now require two underscores instead of one.
>  
> +- `espanso` has been updated from 0.7.3 to 2.1.8. Therefore, migration steps may need to be performed. See [the official migration instructions](https://espanso.org/docs/migration/overview/) for how to perform these migrations. This also adds the `waylandSupport` and `x11Support` flags, which both default to `true`.

```suggestion
- `espanso` has been updated to major version 2. Therefore, migration steps may need to be performed. See [the official migration instructions](https://espanso.org/docs/migration/overview/) for how to perform these migrations. This also adds the `waylandSupport` and `x11Support` flags, which both default to `true`.
```
lets not be to specific about the version icnase it changes
