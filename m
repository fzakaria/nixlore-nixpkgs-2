From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feedreader: remove
Date: Sun, 08 May 2022 23:20:58 +0000
Message-ID: <171384.rc867554762@nixpkgs.nixlore.dev>
In-Reply-To: <171384.rc867527456@nixpkgs.nixlore.dev>
References: <171384@nixpkgs.nixlore.dev> <171384.rc867527456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171384#discussion_r867554762
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -377,6 +377,7 @@ mapAliases ({
>    fast-neural-doodle = throw "fast-neural-doodle has been removed, as the upstream project has been abandoned"; # Added 2020-03-28
>    fastnlo = fastnlo_toolkit; # Added 2021-04-24
>    fedora-coreos-config-transpiler = throw "fedora-coreos-config-transpiler has been renamed to 'butane'"; # Added 2021-04-13
> +  feedreader = throw "FeedReader is no longer activily maintained since 2019. The developer is working on a spiritual successor called NewsFlash."; # Added 2022-05-03

```suggestion
  feedreader = throw "feedreader is no longer activily maintained since 2019. The developer is working on a spiritual successor called NewsFlash."; # Added 2022-05-03
```
