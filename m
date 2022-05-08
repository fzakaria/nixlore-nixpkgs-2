From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mautrix-facebook: 0.4.0 -> unstable-2022-05-06
Date: Sun, 08 May 2022 10:20:42 +0000
Message-ID: <171956.rc867468315@nixpkgs.nixlore.dev>
In-Reply-To: <171956.patch.fa43ff6fe432@nixpkgs.nixlore.dev>
References: <171956@nixpkgs.nixlore.dev> <171956.patch.fa43ff6fe432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171956#discussion_r867468315
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mautrix-facebook/default.nix b/pkgs/servers/mautrix-facebook/default.nix
> @@ -1,19 +1,20 @@
> [...]
>  , python3
>  , stdenv
>  }:
>  
>  python3.pkgs.buildPythonPackage rec {
>    pname = "mautrix-facebook";
> -  version = "0.4.0";
> +  version = "2022-05-06-5e2c4e7f";

```suggestion
  version = "unstable-2022-05-06";
```
