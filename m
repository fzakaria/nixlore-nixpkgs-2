From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo: 1.18.0-rc1-1 -> 1.18.2-0
Date: Fri, 20 Jan 2023 13:51:55 +0000
Message-ID: <208623.rc1082560662@nixpkgs.nixlore.dev>
In-Reply-To: <208623.patch.ea5910f66cdc@nixpkgs.nixlore.dev>
References: <208623@nixpkgs.nixlore.dev> <208623.patch.ea5910f66cdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208623#discussion_r1082560662
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/forgejo/default.nix b/pkgs/applications/version-management/forgejo/default.nix
> @@ -1,25 +1,72 @@
> [...]
> +    ++ lib.optional sqliteSupport "sqlite sqlite_unlock_notify";
> +  tagsString = lib.concatStringsSep " " tags;
> +in
> +
> +buildGoPackage rec {
>    pname = "forgejo";
> -  version = "1.18.0-rc1-1";
> +  version = "1.18.0-1";

```suggestion
  version = "1.18.2-0";
```
