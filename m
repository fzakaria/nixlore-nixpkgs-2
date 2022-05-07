From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upterm: 0.7.3 -> 0.8.2
Date: Sat, 07 May 2022 10:06:04 +0000
Message-ID: <171807.rc867333906@nixpkgs.nixlore.dev>
In-Reply-To: <171807.rc867332526@nixpkgs.nixlore.dev>
References: <171807@nixpkgs.nixlore.dev> <171807.rc867332526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171807#discussion_r867333906
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/upterm/default.nix b/pkgs/tools/misc/upterm/default.nix
> @@ -1,18 +1,18 @@
> [...]
> +  version = "0.8.2";
>  
>    src = fetchFromGitHub {
>      owner = "owenthereal";
>      repo = "upterm";
>      rev = "v${version}";
> -    hash = "sha256-eEzFqKYhsG5e1DVLWJq08NM9xyfn1yPNV0NIgOErj4E=";
> +    sha256 = "1yxj5c1gq6ph986zh1bgkmdwc56bdlxs7c9wifzfy7py7sr0bi95";

```
❯ nix hash to-sri --type sha256 1yxj5c1gq6ph986zh1bgkmdwc56bdlxs7c9wifzfy7py7sr0bi95
sha256-JcUFsj7+Hu++izyxozttyxTGW51vBfgNSvAa/AIrsvs=
```
