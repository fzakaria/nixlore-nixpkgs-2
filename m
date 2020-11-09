From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: fix cross-compilation
Date: Mon, 09 Nov 2020 03:03:34 +0000
Message-ID: <103181.rc519529106@nixpkgs.nixlore.dev>
In-Reply-To: <103181.patch.0e9f925e9b12@nixpkgs.nixlore.dev>
References: <103181@nixpkgs.nixlore.dev> <103181.patch.0e9f925e9b12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103181#discussion_r519529106
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dns/bind/default.nix b/pkgs/servers/dns/bind/default.nix
> @@ -22,6 +22,11 @@ stdenv.mkDerivation rec {
>    patches = [
>      ./dont-keep-configure-flags.patch
>      ./remove-mkdir-var.patch
> +    # Fix cross-compilation (will be included in next release)

```suggestion
    # Fix cross-compilation (will be included in next release after 9.16.8)
```

I like it when you mention the release explicitly just to be sure you know when to remove it.
