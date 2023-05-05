From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ovmf: various improvements (IPv6, TLS, debugging)
Date: Fri, 05 May 2023 14:46:19 +0000
Message-ID: <228348.rc1186186535@nixpkgs.nixlore.dev>
In-Reply-To: <228348.rc1185625017@nixpkgs.nixlore.dev>
References: <228348@nixpkgs.nixlore.dev> <228348.rc1185625017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228348#discussion_r1186186535
X-GitHub-Login: RaitoBezarius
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

Usually, you'd expect that `debug` enables also source-level debugging in the binary, any reason to commit your suggestion?
