From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opendht: support proxy
Date: Fri, 08 Oct 2021 14:05:30 +0000
Message-ID: <140746.rc725042480@nixpkgs.nixlore.dev>
In-Reply-To: <140746.patch.57a1b8476b0d@nixpkgs.nixlore.dev>
References: <140746@nixpkgs.nixlore.dev> <140746.patch.57a1b8476b0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140746#discussion_r725042480
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opendht/default.nix b/pkgs/development/libraries/opendht/default.nix
> @@ -1,6 +1,23 @@
> [...]
> +, msgpack
> +, readline
> +, libargon2
> +, jsoncpp ? null
> +, restinio ? null
> +, http-parser ? null
> +, openssl ? null
> +, fmt ? null

```suggestion
, jsoncpp
, restinio
, http-parser
, openssl
, fmt
```
If you now get an eval error there is likely an error in the code.
