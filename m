From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-stub: init at 0.3.0
Date: Wed, 01 Nov 2023 08:07:21 +0000
Message-ID: <231951.rc1378499851@nixpkgs.nixlore.dev>
In-Reply-To: <231951.patch.42cd251787b6@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev> <231951.patch.42cd251787b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951#discussion_r1378499851
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -297,6 +297,32 @@ rec {
> [...]
> +  i686-unknown-uefi = {
> +    config = "i686-unknown-uefi";
> +    libc = null;
> +    useLLVM = true;
> +    linker = "lld";
> +  };
> +
> +

```suggestion
```
