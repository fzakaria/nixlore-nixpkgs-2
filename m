From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ovmf: various improvements (IPv6, TLS, debugging)
Date: Fri, 05 May 2023 00:42:40 +0000
Message-ID: <228348.rc1185625017@nixpkgs.nixlore.dev>
In-Reply-To: <228348.patch.c449133f880b@nixpkgs.nixlore.dev>
References: <228348@nixpkgs.nixlore.dev> <228348.patch.c449133f880b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228348#discussion_r1185625017
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/OVMF/default.nix b/pkgs/applications/virtualization/OVMF/default.nix
> @@ -3,6 +3,9 @@
>  , secureBoot ? false
>  , httpSupport ? false
>  , tpmSupport ? false
> +, tlsSupport ? false
> +, debug ? false
> +, sourceDebug ? debug

```suggestion
, sourceDebug ? false
```
