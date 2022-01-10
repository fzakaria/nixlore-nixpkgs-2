From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] htpdate 1.2.2 -> 1.3.1
Date: Mon, 10 Jan 2022 12:06:38 +0000
Message-ID: <153875.rc781135031@nixpkgs.nixlore.dev>
In-Reply-To: <153875.patch.a4f9bd1118f2@nixpkgs.nixlore.dev>
References: <153875@nixpkgs.nixlore.dev> <153875.patch.a4f9bd1118f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153875#discussion_r781135031
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/htpdate/default.nix b/pkgs/tools/networking/htpdate/default.nix
> @@ -1,26 +1,26 @@
> [...]
>  
>    makeFlags = [
> -    "INSTALL=install"
> -    "STRIP=${stdenv.cc.bintools.targetPrefix}strip"
>      "prefix=$(out)"
>    ];
>  
> -  enableParallelBuilding = true;

```suggestion
```
