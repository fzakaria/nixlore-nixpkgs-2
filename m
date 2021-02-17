From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zap: 2.7.0 -> 2.10.0
Date: Wed, 17 Feb 2021 14:07:09 +0000
Message-ID: <113164.rc577637857@nixpkgs.nixlore.dev>
In-Reply-To: <113164.patch.f165571b23a6@nixpkgs.nixlore.dev>
References: <113164@nixpkgs.nixlore.dev> <113164.patch.f165571b23a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113164#discussion_r577637857
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/zap/default.nix b/pkgs/tools/networking/zap/default.nix
> @@ -1,31 +1,26 @@
> [...]
> -    repo = "zaproxy";
> -    rev =version;
> -    sha256 = "1bz4pgq66v6kxmgj99llacm1d85vj8z78jlgc2z9hv0ha5i57y32";
> +  version = "2.10.0";
> +
> +  src = fetchTarball {
> +    url =
> +      "https://github.com/zaproxy/zaproxy/releases/download/v${version}/ZAP_${version}_Linux.tar.gz";

```suggestion
    url = "https://github.com/zaproxy/zaproxy/releases/download/v${version}/ZAP_${version}_Linux.tar.gz";
```
