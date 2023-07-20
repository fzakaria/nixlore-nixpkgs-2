From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jesec-rtorrent: Add patch to prevent segfault
Date: Thu, 20 Jul 2023 09:55:59 +0000
Message-ID: <244416.rc1269231028@nixpkgs.nixlore.dev>
In-Reply-To: <244416.patch.8aebea6f40c0@nixpkgs.nixlore.dev>
References: <244416@nixpkgs.nixlore.dev> <244416.patch.8aebea6f40c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244416#discussion_r1269231028
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/jesec-rtorrent/default.nix b/pkgs/applications/networking/p2p/jesec-rtorrent/default.nix
> @@ -21,6 +21,10 @@ stdenv.mkDerivation rec {
>      hash = "sha256-i7c1jSawHshj1kaXl8tdpelIKU24okeg9K5/+ht6t2k=";
>    };
>  
> +  patches = [
> +    ./avoid-stack-overflow-for-lockfile-buf.patch

```suggestion
    ./000-avoid-stack-overflow-for-lockfile-buf.patch
```
