From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/release-notes: add entry for #191713
Date: Sat, 26 Nov 2022 02:51:14 +0000
Message-ID: <202918.rc1032728887@nixpkgs.nixlore.dev>
In-Reply-To: <202918.patch.a4f053f0e4f5@nixpkgs.nixlore.dev>
References: <202918@nixpkgs.nixlore.dev> <202918.patch.a4f053f0e4f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202918#discussion_r1032728887
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -250,6 +250,8 @@ Available as [services.patroni](options.html#opt-services.patroni.enable).
>  
>  - The `nix.checkConfig` option now fully disables the config check. The new `nix.checkAllErrors` option behaves like `nix.checkConfig`  previously did.
>  
> +- `nix.buildMachines` got a new submodule option `protocol`. An uncodumented hack to set the protcol via `hostName` is not longer working and the protocol should be used instead.

Minor spelling and grammar

```suggestion
- `nix.buildMachines` got a new submodule option `protocol`. An undocumented hack to set the protocol via `hostName` is no longer working and the `protocol` option should be used instead.
```

and ofc regenerate the xml
