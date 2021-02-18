From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] swtpm: init at 0.5.2
Date: Thu, 18 Feb 2021 02:54:10 +0000
Message-ID: <113362.rc578091783@nixpkgs.nixlore.dev>
In-Reply-To: <113362.patch.7777e229a1ca@nixpkgs.nixlore.dev>
References: <113362@nixpkgs.nixlore.dev> <113362.patch.7777e229a1ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113362#discussion_r578091783
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/libtpms/default.nix b/pkgs/tools/security/libtpms/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  nativeBuildInputs = [
> +    autoreconfHook
> +    pkg-config
> +    perl # needed for pod2man
> +  ];
> +  buildInputs = [
> +    openssl
> +  ];

```suggestion
  ];
  

  buildInputs = [ openssl ];
```
