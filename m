From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mokutil: init at 0.5.0
Date: Thu, 10 Mar 2022 16:24:15 +0000
Message-ID: <163434.rc823909897@nixpkgs.nixlore.dev>
In-Reply-To: <163434.patch.086e227ab990@nixpkgs.nixlore.dev>
References: <163434@nixpkgs.nixlore.dev> <163434.patch.086e227ab990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163434#discussion_r823909897
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/mokutil/default.nix b/pkgs/tools/security/mokutil/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ autoreconfHook pkg-config ];
> +  buildInputs = [ openssl efivar keyutils ];
> +
> +  meta = with lib;{
> +    homepage = "https://github.com/lcp/mokutil";
> +    description = "The utility to manipulate machines owner keys which managed in shim";

```suggestion
    description = "Utility to manipulate machines owner keys";
```
This is shorter and it's also the same as the description in the man page.
