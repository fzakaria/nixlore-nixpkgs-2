From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl-impersonate: init at 0.5.4 and replace curl-impersonate-bin
Date: Tue, 04 Oct 2022 13:33:41 +0000
Message-ID: <194310.rc986873109@nixpkgs.nixlore.dev>
In-Reply-To: <194310.patch.e28c49d86d43@nixpkgs.nixlore.dev>
References: <194310@nixpkgs.nixlore.dev> <194310.patch.e28c49d86d43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194310#discussion_r986873109
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/curl-impersonate/default.nix b/pkgs/tools/networking/curl-impersonate/default.nix
> @@ -1,27 +1,190 @@
> [...]
> +      autoconf
> +      automake
> +      libtool
> +      unzip
> +      go
> +      findutils
> +      gnugrep
> +      patchelf

```suggestion
```
part of stdenv
