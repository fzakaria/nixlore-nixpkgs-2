From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] check-meta.nix, lib/types.nix: type check changes, more documentation
Date: Mon, 19 Sep 2022 08:43:25 +0000
Message-ID: <191171.rc973998328@nixpkgs.nixlore.dev>
In-Reply-To: <191171.patch.6762de9a28e2@nixpkgs.nixlore.dev>
References: <191171@nixpkgs.nixlore.dev> <191171.patch.6762de9a28e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191171#discussion_r973998328
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -158,6 +158,9 @@ Available as [services.patroni](options.html#opt-services.patroni.enable).
>  
>  - riak package removed along with `services.riak` module, due to lack of maintainer to update the package.
>  
> +- The (previously undocumented) nixpkgs configuration option `checkMeta` now defaults to `true`. This may cause evaulation

```suggestion
- The (previously undocumented) Nixpkgs configuration option `checkMeta` now defaults to `true`. This may cause evaulation
```
