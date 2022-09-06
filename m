From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sscep: init at 0.10.0
Date: Tue, 06 Sep 2022 13:40:23 +0000
Message-ID: <141630.rc963723225@nixpkgs.nixlore.dev>
In-Reply-To: <141630.patch.7306c75b5112@nixpkgs.nixlore.dev>
References: <141630@nixpkgs.nixlore.dev> <141630.patch.7306c75b5112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141630#discussion_r963723225
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sscep/default.nix b/pkgs/tools/security/sscep/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  ];
> +
> +  preConfigure = "./bootstrap.sh";
> +
> +  meta = with lib; {
> +    description = "Command line client for the SCEP protocol";
> +    homepage = "https://github.com/certnanny/sscep";
> +    license = [ licenses.bsd3 licenses.openssl licenses.vsl10 ];

```suggestion
    license = with linceses; [ bsd3 openssl vsl10 ];
```
